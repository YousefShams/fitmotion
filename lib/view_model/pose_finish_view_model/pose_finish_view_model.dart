// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:fitmotion/shared/constants/general_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:fitmotion/model/user_model.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/constants/database_keys.dart';
import 'package:fitmotion/shared/enums/exercise_mode.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import 'package:fitmotion/shared/services/exercise_variables.dart';
import '../../repository/calculator_repository.dart';
import '../../repository/user_repository.dart';
import '../../repository/tts_repository.dart';
import '../../shared/enums/activity_type_enum.dart';

class PoseFinishViewModel {

  final UserRepository userRepo;
  final CalculatorRepository userCalcRepo;
  PoseFinishViewModel(this.userRepo, this.userCalcRepo);

  final poses = ExerciseVariables.getCurrentExercises();
  int accuracy = ExerciseVariables.getAccuracy();
  int maxPoseLevel = 1;
  int progressionNum = 0;
  int secondsSpent = ExerciseVariables.getSecondsSpent();
  int calories = ExerciseVariables.getCalories().round();
  int totalScore = ExerciseVariables.getAccuracy() * ExerciseVariables.getCurrentExercises().length;
  bool notInPractice = ExerciseVariables.exerciseMode != ExerciseMode.practice;
  bool inJourney = ExerciseVariables.exerciseMode == ExerciseMode.journey;
  late UserModel newUserData;

  Future sendStats() async {
    speakCelebration();
    _calculateStats();
    sendAnalytics();
    await _combineStats();
    await _sendStatsToLocal();
    await _sendStatsToRemote();
    await _reset();
  }


  void _calculateStats() {
    //progressionNum, level, secondsSpent ,previousPoses, totalScore, accuracy
    for (var pose in poses) {
      if(pose.difficulty > maxPoseLevel) maxPoseLevel = pose.difficulty;
      progressionNum += pose.difficulty;
    }
  }


  Future _combineStats() async {
    final user = (userRepo.getCurrentUserFromLocal())!;

    final currentProgressionNum = (inJourney)
        ? user.progressionNum + progressionNum : user.progressionNum;

    final currentLevel = (inJourney)
        ? max(maxPoseLevel, user.level) : user.level;

    final currentSecondsSpent = user.secondsSpent + secondsSpent;
    final currentCalories = user.calories + calories;

    final posesNames = List<String>.from(poses.map((pose) => pose.name).toList());
    final List<String> currentPreviousPosesNames = [...user.previousPosesNames, ...posesNames];

    final currentAccuracy = (notInPractice) ?
    ((user.accuracy * user.previousPosesNames.length) + (accuracy*poses.length)) /
      (user.previousPosesNames.length + poses.length) : user.accuracy;

    final currentTotalScore = (inJourney) ? user.totalScore + totalScore : user.totalScore;

    newUserData = user.copyWith(
      newProgressionNum: currentProgressionNum.toInt(),
      newPreviousPoses: currentPreviousPosesNames, newCalories: currentCalories,
      newLevel: currentLevel.toInt(), newSecondsSpent: currentSecondsSpent.toInt(),
      newTotalScore: currentTotalScore.toInt(), newAccuracy: currentAccuracy.toInt(),
    );
  }

  Future _sendStatsToLocal() async {
    await userRepo.saveCurrentUserInLocal(newUserData.toDatabase());
    await userRepo.saveExerciseTrackerInLocal(poses.length, calories, secondsSpent);

    if(inJourney) await userRepo.saveCompletedRecommendedPosesInLocal();
    if(ExerciseVariables.exerciseMode == ExerciseMode.monthlyPlan) {
      await userRepo.savePlanDaysCompleted(ExerciseVariables.plan);
    }
  }


  Future _sendStatsToRemote() async {
    try {
      userRepo.saveCurrentUserInRemote(newUserData.toDatabase());
    }
    catch(e) {
      debugPrint(e.toString());
    }
  }

  Future _reset() async {
    if(inJourney) {
      await userRepo.saveDataInLocal(dbName: DBKeys.recommendedPosesBoxKey,
          value: {DBKeys.posesNamesKey: <String>[]});
    }
  }

  int getTimePerformed() {
    final seconds = ExerciseVariables.getSecondsSpent();
    return (seconds<60) ? seconds : (seconds/60).round();
  }
  String getTimePerformedTitle() {
    final seconds = ExerciseVariables.getSecondsSpent();
    return (seconds<60) ? "Seconds" : "Minutes";
  }

  bool shouldCelebrate() {
    if (accuracy >= GeneralConstants.celebrationAccuracy) return true;
    else return false;
  }

  int get viewPercentage {
    if(notInPractice) {
      return accuracy;
    }
    else {
      if(poses.first.calculator.getType()==ActivityType.fitness) {
        return (accuracy==0) ? 0 : 100;
      }
      else {
        return accuracy;
      }
    }

  }

  String getValueString() {
    final String result;
    if(poses.length==1 && poses.first.calculator.getType()==ActivityType.fitness) {
      result = ((accuracy*poses.first.length)/100).toStringAsFixed(0);
    }
    else {
      result = "${min(accuracy, 100).toStringAsFixed(0)}%";
    }
    return result;
  }

  String getPercentageTitle() {
    if(poses.length==1 && poses.first.calculator.getType()==ActivityType.fitness) {
      return "Repetitions";
    }
    else {
      return "Accuracy";
    }
  }

  String getCelebrationTitle() {
    return shouldCelebrate() ? "Congratulations!" : "Don't give up!";
  }

  String getExerciseFinishAsset() {
    return shouldCelebrate() ? AssetsData.cupAnimation : AssetsData.silverMedalImage;
  }

  void speakCelebration() async {

    await TtsRepository.stop();
    final audio = AudioService();
    if(shouldCelebrate()) audio.play(AssetsData.cheeringAudio, volume: 0.3);

    Future.delayed( const Duration(milliseconds: 1000), (){

      TtsRepository.speak(getCelebrationTitle());
      //final shouldTts = Random().nextInt(2) == 0 ? true : false;
      //if(shouldTts) TtsRepository.speak(getCelebrationTitle());
      //else audio.play(AssetsData.niceExerciseAudio);

    });
  }

  Future sendAnalytics() async {
    try {
      await FacebookAppEvents().logEvent(name: "workout session complete", parameters: {"length": poses.length});
      await FirebaseAnalytics.instance.logEvent(name: "workout session complete", parameters: {"length": poses.length});
    }
    catch(_){}
  }

}