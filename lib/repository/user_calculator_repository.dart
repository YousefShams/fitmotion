import 'dart:math';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/yoga_activity_model.dart';
import '../shared/constants/poses_data.dart';

class UserCalculatorRepository {

  List<YogaActivity> calculateProgression(UserModel user, UserRepository userRepo) {

    //Checking current level
    int numOfPerformedLevelPoses = 0;
    int numOfLevelPoses = 0;

    List<String> prevPoseNames = [];
    List<YogaActivity> currLevelPosesNotPerformed = [];

    for (YogaActivity prevPose in user.getPreviousPoses()) {
      bool isContainName = prevPoseNames.contains(prevPose.name);

      if (prevPose.difficulty == user.level && !isContainName ) numOfPerformedLevelPoses++;

      prevPoseNames.add(prevPose.name);
    }

    for (Map jsonPose in YogaExercisesData) {
      final pose = YogaActivity.fromDatabase(jsonPose);

      if (pose.difficulty == user.level) {
        numOfLevelPoses++;

        if( !(prevPoseNames.contains(pose.name)) ) {
          currLevelPosesNotPerformed.add(pose);
        }
      }

    }


    if (numOfLevelPoses == numOfPerformedLevelPoses) {
      user.level = user.level + 1;

      for (Map pose in YogaExercisesData) {
        if (pose["difficulty"] == user.level) {
          currLevelPosesNotPerformed.add(YogaActivity.fromDatabase(pose));
        }
      }

    }


    //Calculate Progression Number
    int progressionNum = ExerciseConsts.progressionNumberAddFactor;

    for (var pose in user.getPreviousPoses()) {
      progressionNum += pose.difficulty;
    }

    //Calculate Recommended Poses
    num progressionNumTemp = progressionNum;
    List<YogaActivity> recommendedPoses = [];
    var random = Random();

    if(currLevelPosesNotPerformed.isNotEmpty) {
      int randomIndex = random.nextInt(currLevelPosesNotPerformed.length);
      final randomNotPerformedPose = currLevelPosesNotPerformed[randomIndex];
      recommendedPoses.add(randomNotPerformedPose);

      //currLevelPosesNotPerformed.remove(recommendedPoses[0]);
      progressionNumTemp-= randomNotPerformedPose.difficulty;
    }

    while(progressionNumTemp>0) {
      int randomIndex = random.nextInt(YogaExercisesData.length);
      final pose = YogaActivity.fromDatabase(YogaExercisesData[randomIndex]);
      if (pose.difficulty <= user.level) {
        recommendedPoses.add(pose);
        progressionNumTemp-= pose.difficulty;
      }
    }


    //if more than max number of exercises
    const maxExercises = ExerciseConsts.maxNumOfExercises;

    if(recommendedPoses.length > maxExercises) {
      final limitedPoses = recommendedPoses.sublist(0,maxExercises);
      limitedPoses.shuffle();
      return limitedPoses;
    }
    else {
      return recommendedPoses;
    }
  }

  dynamic calculateSecondsSpent(List<Activity> previousPoses) {
    int totalSeconds = 0;
    for (var pose in previousPoses) { totalSeconds += pose.time; }
    return totalSeconds;
  }

}