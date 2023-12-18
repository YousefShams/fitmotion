import 'dart:math';
import 'package:fitmotion/repository/base_calculator_repository.dart';
import 'package:fitmotion/repository/status_calculator_repository.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:flutter/material.dart';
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

  List<int> calculateHitObjectsIndices(List<Landmark> landmarks,
      List<Offset> gameObjectsOffsets, double width, double height) {
    final handLandmarks = landmarks.where((l) => ExerciseConsts.handIndices.contains(l.index)).toList();
    List<int> hitGameObjectsIndices = [];
    for(var handLandmarkNorm in handLandmarks) {
      int gameObjectIndex = 0;
      const gameObjectRadius = ExerciseConsts.gameLandmarkRadius;
      final handLandmark = handLandmarkNorm.copyWith(handLandmarkNorm.x*width,
          handLandmarkNorm.y*height);

      for(var gameObjectOffset in gameObjectsOffsets) {

        final gameObjectLandmark = Landmark((gameObjectOffset.dx*width)+gameObjectRadius,
            (gameObjectOffset.dy*height)+gameObjectRadius, 0, "", -1, -1);

        final distance = CalculatorRepository.calculateDistanceBetweenTwoLandmarks(
            handLandmark, gameObjectLandmark);

        final isTouching = distance < (gameObjectRadius*2);
        if(isTouching) { hitGameObjectsIndices.add(gameObjectIndex); }
        gameObjectIndex++;
      }
    }
    return hitGameObjectsIndices.toList();
  }

  double calculateCurrentScore(bool isHit, double currentScore) {
    if(isHit) return currentScore+ExerciseConsts.fitnessScoreAddFactor;
    return currentScore;
  }

  List<double> calculateAccuracy(List<double> accuracies, bool isHit,
      double currentScore, int exerciseLength) {
    if(isHit) return [currentScore/ExerciseConsts.fitnessScoreAddFactor/exerciseLength*100];
    return accuracies.toList();
  }

  List<Offset> calculateGameObjectOffset(bool isHit, List<Offset> gameObjectsOffsets,
      List<int> hitGameObjectsIndices, double width, double height) {

    List<Offset> newGameObjectsOffsets = gameObjectsOffsets.toList();
    gameObjectsOffsets.asMap().forEach((index, value) {
      if(hitGameObjectsIndices.contains(index)) newGameObjectsOffsets.removeAt(index);
    });

    final rand = Random();
    const radius = ExerciseConsts.gameLandmarkDimensionLength;
    const buttonsHeight = ExerciseConsts.exerciseButtonHeight;
    final randomX = (rand.nextInt((width-radius).toInt()))/width;
    final randomY = (rand.nextInt((height-radius-buttonsHeight).toInt()))/height;

    if(isHit || (!isHit && gameObjectsOffsets.isEmpty)) {
      newGameObjectsOffsets.add(Offset(randomX,randomY));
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
    MirrorCheckerInfo mirrorCheckerInfo, List<Offset> gameObjectsOffsets
  ) {

    final uiLandmarks = landmarkUiRepo.getUiLandmarks(landmarks, frameDimensions);

    final hitGameObjectsIndices = calculateHitObjectsIndices(uiLandmarks,
        gameObjectsOffsets, width, height);

    final isHit = hitGameObjectsIndices.isNotEmpty;


    final newPrevCurrentScore = currentScore;


    final newCurrentScore = calculateCurrentScore(isHit, currentScore);


    final newAccuracies = calculateAccuracy(accuracies, isHit, currentScore,exercise.length);


    final landmarksCircleWidgets = landmarkUiRepo.generateHandCircleWidgets(
        landmarks, height, width, frameDimensions);

    final landmarksLineWidgets = <Widget>[];


    final landmarksGameHitOffsets = calculateGameObjectOffset(isHit,
        gameObjectsOffsets, hitGameObjectsIndices, width, height);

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
}