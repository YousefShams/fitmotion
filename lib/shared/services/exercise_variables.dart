import 'dart:math';

import 'package:collection/collection.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/shared/enums/activity_type_enum.dart';
import '../../model/activity_model.dart';
import '../constants/exercise_constants.dart';
import '../enums/exercise_mode.dart';

class ExerciseVariables {

  static ExerciseMode exerciseMode = ExerciseMode.practice;

  static Map<ExerciseMode, List<Activity>> currentExercises =
  ExerciseMode.values.asMap().map((i,mode) => MapEntry(mode, <Activity>[]));

  static int initialExercisePoseIndex = 0;

  static int currentExerciseIndex = 0;

  static int secondsSpent = 0;

  static double calories = 0;

  static late MonthlyPlan plan;

  static Map<int,int> reportErrors = {};

  static List<double> allAccuracies = [];

  static List<Activity> getCurrentExercises() {
    return currentExercises[exerciseMode]!;
  }

  static void setExerciseMode(ExerciseMode value) {
    exerciseMode = value;
    currentExerciseIndex = initialExercisePoseIndex;
    //allAccuracies.clear();
    reset();
  }

  static void setExercises(List<Activity> poses) {
    currentExercises[exerciseMode]?.addAll(poses);
  }

  static void setPlan(MonthlyPlan monthlyPlan) {
    plan = monthlyPlan;
  }

  static bool isInExerciseList() {
     return getCurrentExercises().length > 1 || exerciseMode == ExerciseMode.journey;
  }

  static Activity getCurrentExercise() {
    return currentExercises[exerciseMode]![currentExerciseIndex];
  }

  static Activity getNextExercise() {
    currentExerciseIndex = currentExerciseIndex + 1;
    return currentExercises[exerciseMode]![currentExerciseIndex];
  }


  static bool isFirstExercise() {
    return  currentExerciseIndex==0;
  }


  static bool isLastExercise() {
    return currentExerciseIndex==currentExercises[exerciseMode]!.length-1;
  }

  static void update(int seconds, Map<int,int> errors, List<double> accuracies,
      double exerciseMET, int bodyWeight, ActivityType exerciseType,
      double score, int frameTime, int visibleTimes) {

    updateAccuracies(accuracies);
    updateCalories(exerciseMET, seconds, bodyWeight, exerciseType, score,
        visibleTimes, frameTime);
    updateSecondsSpent(seconds);
    updateReportErrors(errors);
  }

  static void updateSecondsSpent(int seconds) {
    secondsSpent += seconds;
  }

  static void updateReportErrors(Map<int,int> errors) {
    Map<int,int> newErrors = reportErrors;
    errors.forEach((index, error) {
      newErrors[index] = newErrors[index]! + error;
    });
    reportErrors = newErrors;
  }

  static void updateAccuracies (List<double> accuracies) {
    final result = accuracies.isEmpty ? 0.0 : accuracies.average;
    allAccuracies.add(result);
  }

  static void updateCalories (double exerciseMET, int seconds, int userWeight,
      ActivityType exerciseType, double score, int visibleTimes, int frameTime) {
    final fitnessSeconds = score/ExerciseConsts.fitnessScoreAddFactor*5;
    final userVisibilityFactor = min(1, (visibleTimes/(1000/frameTime))/seconds);
    final yogaSeconds = seconds * userVisibilityFactor;
    final calsSeconds = exerciseType==ActivityType.yoga ? yogaSeconds : fitnessSeconds;
    print("yogaSeconds : $visibleTimes");


    calories +=  exerciseMET * userWeight * (calsSeconds/60/60);
  }

  static double getCalories() {
    return calories;
  }

  static int getSecondsSpent() {
    return secondsSpent;
  }

  static int getAccuracy() {
    if(allAccuracies.isEmpty) return 0;
    return allAccuracies.average.toInt();
  }

  static Map<int,int> getReportErrors() {
    if(reportErrors.isEmpty) {
      return ExerciseConsts.angelNames.map((key, value)=> MapEntry(key, 0));
    }
    else {
      return reportErrors;
    }
  }


  static void reset() {
    currentExercises[exerciseMode]!.clear();

    currentExerciseIndex = 0;

    secondsSpent = 0;

    calories = 0;

    allAccuracies.clear();

    reportErrors = ExerciseConsts.angelNames.map((key, value)=> MapEntry(key, 0));
  }

}