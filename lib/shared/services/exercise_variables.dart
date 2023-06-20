import 'package:collection/collection.dart';
import '../../model/activity_model.dart';
import '../../repository/exercise_repository.dart';
import '../constants/exercise_constants.dart';

class ExerciseVariables {

  static bool isInRecommendedExercises = true;

  static final exerciseRepo = CalculatorRepository();

  static Map<bool, List<Activity>> currentExercises = {
    true: [],
    false: [],
  };

  static int initialExercisePoseIndex = 0;

  static int currentExerciseIndex = 0;

  static int secondsSpent = 0;

  static double calories = 0;

  static Map<int,int> reportErrors = {};

  static List<double> allAccuracies = [];

  static List<Activity> getCurrentExercises() {
    return currentExercises[isInRecommendedExercises]!;
  }

  static void setIsInRecommendedExercises(bool value) {
    isInRecommendedExercises = value;
    currentExerciseIndex = initialExercisePoseIndex;
    //allAccuracies.clear();
    reset();
  }

  static void setExercises(List<Activity> poses) {
    currentExercises[isInRecommendedExercises] = poses;
  }

  static bool isInExerciseList() {
     return getCurrentExercises().length > 1 || isInRecommendedExercises;
  }

  static Activity getCurrentExercise() {
    return currentExercises[isInRecommendedExercises]![currentExerciseIndex];
  }

  static Activity getNextExercise() {
    currentExerciseIndex = currentExerciseIndex + 1;
    return currentExercises[isInRecommendedExercises]![currentExerciseIndex];
  }


  static bool isFirstExercise() {
    return  currentExerciseIndex==0;
  }


  static bool isLastExercise() {
    return currentExerciseIndex==currentExercises[isInRecommendedExercises]!.length-1;
  }

  static void update(int seconds, Map<int,int> errors, List<double> accuracies, Activity exercise) {
    updateAccuracies(accuracies);
    updateCalories(exercise, seconds);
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
    allAccuracies.addAll(accuracies);
  }

  static void updateCalories (Activity exercise, int seconds) {
    calories += seconds/60 * exercise.calories;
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
    currentExercises[isInRecommendedExercises]!.clear();

    currentExerciseIndex = 0;

    secondsSpent = 0;

    calories = 0;

    allAccuracies.clear();

    reportErrors = ExerciseConsts.angelNames.map((key, value)=> MapEntry(key, 0));
  }

}