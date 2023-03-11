import 'package:collection/collection.dart';
import '../../model/activity_model.dart';
import '../../repository/calculator_repository.dart';

class ExerciseVariables {

  static bool isInRecommendedPoses = true;

  static final userCalcRepo = CalculatorRepository();

  static Map<bool, List<Activity>> currentPoses = {
    true: [],
    false: [],
  };

  static int initialCurrentPoseIndex = 0;

  static int currentPoseIndex = 0;

  static int secondsSpent = 0;

  static List<double> allAccuracies = [];

  static List<Activity> getCurrentPoses() {
    return currentPoses[isInRecommendedPoses]!;
  }

  static void setIsInRecommendedPoses(bool value) {
    isInRecommendedPoses = value;
    currentPoseIndex = initialCurrentPoseIndex;
    allAccuracies.clear();
  }

  static void setPoses(List<Activity> poses) {
    currentPoses[isInRecommendedPoses] = poses;
  }


  static Activity getCurrentPose() {
    return currentPoses[isInRecommendedPoses]![currentPoseIndex];
  }

  static Activity getNextPose() {
    currentPoseIndex = currentPoseIndex + 1;
    return currentPoses[isInRecommendedPoses]![currentPoseIndex];
  }


  static bool isFirstRecommendedPose() {
    return isInRecommendedPoses && (currentPoseIndex==0);
  }

  static bool isLastRecommendedPose() {
    return isInRecommendedPoses && (currentPoseIndex==currentPoses[isInRecommendedPoses]!.length-1);
  }

  static void updateSecondsSpent(int seconds) {
    secondsSpent += seconds;
  }

  static int getSecondsSpent() {
    return secondsSpent;
  }

  static void updateAccuracies (List<double> accuracies) {
    allAccuracies.addAll(accuracies);
  }

  static int getAccuracy() {
    if(allAccuracies.isEmpty) return 0;
    return allAccuracies.average.toInt();
  }

  static void reset() {
    currentPoses[isInRecommendedPoses]!.clear();

    currentPoseIndex = 0;

    secondsSpent = 0;

    allAccuracies.clear();
  }

}