import 'package:collection/collection.dart';
import 'package:onboarding/model/activity_model.dart';
import '../constants/exercise_constants.dart';

class ExerciseVariables {

  static bool isInRecommendedPoses = false;

  static List<Activity> recommendedPoses = [];

  static int initialCurrentPoseIndex = 0;

  static int currentPoseIndex = 0;

  static List<double> allAccuracies = [];

  static void setIsInRecommendedPoses(bool value) {
    isInRecommendedPoses = value;
    currentPoseIndex = initialCurrentPoseIndex;
    allAccuracies.clear();
  }

  static void setRecommendedPoses(List<Activity> poses) {
    recommendedPoses = poses.toList();
  }

  static Activity getCurrentRecommendedPose() {
    return recommendedPoses[currentPoseIndex];
  }

  static Activity getNextRecommendedPose() {
    currentPoseIndex = currentPoseIndex + 1;
    return recommendedPoses[currentPoseIndex];
  }

  // static void incrementPoseIndex() {
  //   currentPoseIndex = currentPoseIndex + 1;
  // }

  static bool isFirstPose() {
    return isInRecommendedPoses && (currentPoseIndex==0);
  }

  static bool isLastPose() {
    return isInRecommendedPoses && (currentPoseIndex==recommendedPoses.length-1);
  }


  static int getSecondsSpent() {
    return ExerciseConsts.exerciseTime * (currentPoseIndex+1);
  }

  static void updateAccuracies (List<double> accuracies) {
    allAccuracies.addAll(accuracies);
  }

  static int getAccuracy() {
    if(allAccuracies.isEmpty) return 0;
    return allAccuracies.average.toInt();
  }

  static void reset() {
    isInRecommendedPoses = false;

    recommendedPoses.clear();

    currentPoseIndex = 0;

    allAccuracies.clear();
  }

}