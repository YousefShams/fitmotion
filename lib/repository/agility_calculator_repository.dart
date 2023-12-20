import 'dart:math';
import 'package:fitmotion/model/agility_game_object.dart';
import 'package:fitmotion/repository/base_calculator_repository.dart';
import 'package:fitmotion/repository/status_calculator_repository.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/activity_model.dart';
import '../model/exercise_results.dart';
import '../model/landmark_model.dart';
import '../model/mirror_checker_info.dart';
import '../shared/enums/activity_status_enum.dart';
import 'calculator_repository.dart';
import 'detector_repository.dart';
import 'error_speech_repository.dart';
import 'landmarks_widgets_repository.dart';

class AgilityCalculatorRepository implements BaseCalculatorRepository{

  List<String> calculateHitObjectsIndices(List<Landmark> landmarks,
      List<AgilityGameObject> gameObjects, double width, double height) {
    final agilityLandmarks = landmarks.where((l) =>
        ExerciseConsts.agilityPartsIndices.contains(l.index)).toList();

    List<String> hitGameObjectsIds = [];
    for(var agilityPartLandmarkNorm in agilityLandmarks) {
      const gameObjectRadius = ExerciseConsts.gameLandmarkRadius;
      final agilityLandmark = agilityPartLandmarkNorm.copyWith(
          agilityPartLandmarkNorm.x*width, agilityPartLandmarkNorm.y*height);

      for(var gameObject in gameObjects) {

        final gameObjectLandmark = Landmark((gameObject.offset.dx*width)+gameObjectRadius,
            (gameObject.offset.dy*height)+gameObjectRadius, 0, "", -1, -1);

        final distance = CalculatorRepository.calculateDistanceBetweenTwoLandmarks(
            agilityLandmark, gameObjectLandmark);

        final isTouching = distance < (gameObjectRadius+ExerciseConsts.agilityPartRadius);
        if(isTouching) { hitGameObjectsIds.add(gameObject.id); }
      }
    }
    return hitGameObjectsIds.toList();
  }

  List<AgilityGameObject> getNonTimeOutObjects(List<AgilityGameObject> gameObjects){
    return gameObjects.where((object) => object.secondsRemaining>0).toList();
  }

  double calculateCurrentScore(int numOfHitObjects, double currentScore) {
    return currentScore+(ExerciseConsts.fitnessScoreAddFactor*numOfHitObjects);
  }

  List<double> calculateAccuracy(List<double> accuracies, int numOfHitObjects,
      double currentScore, int exerciseLength) {
    if(numOfHitObjects!=0) {
      return [currentScore / ExerciseConsts.fitnessScoreAddFactor / exerciseLength * 100];
    }
    return accuracies.toList();
  }

  List<AgilityGameObject> calculateGameObjectOffsets(
      List<AgilityGameObject> existingGameObjectsOffsets,
      List<String> hitGameObjectsIds, double width, double height, double accuracy) {

    List<AgilityGameObject> newGameObjectsOffsets = existingGameObjectsOffsets.toList();

    for (var gameObject in existingGameObjectsOffsets) {
      if(hitGameObjectsIds.contains(gameObject.id)) newGameObjectsOffsets.removeWhere((obj)=> obj.id==gameObject.id);
    }

    final rand = Random();
    const radius = ExerciseConsts.gameLandmarkDimensionLength;
    const buttonsHeight = ExerciseConsts.exerciseButtonHeight;


    if(existingGameObjectsOffsets.isEmpty) {
      final gameObjectGenNum = rand.nextInt(2)+1;
      for(int i = 0; i<gameObjectGenNum ; i++) {
        final randomX = (rand.nextInt((width-radius).toInt()))/width;
        final randomY = (rand.nextInt((height-radius-buttonsHeight).toInt()))/height;
        newGameObjectsOffsets.add(AgilityGameObject(Offset(randomX,randomY)));
        if(accuracy<25) break;
      }
    }
    return newGameObjectsOffsets.toList();
  }

  @override
  Future<ExerciseResults> calculateExerciseResults(
    Activity exercise, List<Landmark> landmarks, ActivityStatus currStatus,
    Map<int,bool> isPoseMirrored, Map<int,bool> shouldMirrorResults,
    List<double> accuracies, double currentScore, double prevCurrentScore,
    Map<int,int> coachErrors, Map<int,int> reportErrors, DateTime startTime,
    StatusCalculatorRepository statusRepo, ActivityStatus? prevDifferentStatus,
    double width, double height, LandmarksWidgetsRepository landmarkUiRepo,
    bool guideVisible, Map<String, double?> frameDimensions, int guideScreenFactor,
    bool isNotInLast5, DateTime lastSpeak, ErrorSpeechRepository errorSpeechRepo,
    DetectorRepository detectorRepo, CalculatorRepository calculatorRepo,
    MirrorCheckerInfo mirrorCheckerInfo, List<AgilityGameObject> existingGameObjects
  ) {

    final gameObjects = getNonTimeOutObjects(existingGameObjects);

    final uiLandmarks = landmarkUiRepo.getUiLandmarks(landmarks, frameDimensions);

    final hitGameObjectsIds = calculateHitObjectsIndices(uiLandmarks,
        gameObjects, width, height);

    final numOfHitObjects = hitGameObjectsIds.length;


    final newPrevCurrentScore = currentScore;


    final newCurrentScore = calculateCurrentScore(numOfHitObjects, currentScore);


    final newAccuracies = calculateAccuracy(accuracies, numOfHitObjects,
        newCurrentScore,exercise.length);


    final landmarksCircleWidgets = landmarkUiRepo.generateHandCircleWidgets(
        landmarks, height, width, frameDimensions);

    final landmarksLineWidgets = <Widget>[];


    final landmarksGameHitOffsets = calculateGameObjectOffsets(gameObjects,
        hitGameObjectsIds, width, height, accuracies.isEmpty ? 0 : accuracies.first);

    return Future.value(
      ExerciseResults(mirrorCheckerInfo, newAccuracies, coachErrors,
        reportErrors, prevDifferentStatus, currStatus, 0,
        newPrevCurrentScore, newCurrentScore, false, true, landmarksCircleWidgets,
        landmarksLineWidgets, landmarksGameHitOffsets
      )
    );
  }

  @override
  ActivityStatus getInitialStatus() {
    return ActivityStatus.start;
  }

  @override
  ActivityType getType() {
    return ActivityType.fitness;
  }

  @override
  Map<int, bool> isMirrored() {
    return ExerciseConsts.angleIndices.asMap().map((i, value) => MapEntry(i, false));
  }

  @override
  PoseDetectionModel getModelType() => PoseDetectionModel.base;
}