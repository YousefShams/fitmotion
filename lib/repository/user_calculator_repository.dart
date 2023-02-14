import 'dart:math';

import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';

import '../model/activity_model.dart';
import '../shared/constants/poses_data.dart';

class UserCalculatorRepository {

  List<Activity> calculateProgression(UserModel user, UserRepository userRepo) {

    //Checking current level
    int numOfPerformedLevelPoses = 0;
    int numOfLevelPoses = 0;

    List<String> prevPoseNames = [];
    List<Activity> currLevelPosesNotPerformed = [];

    for (Activity prevPose in user.getPreviousPoses()) {
      bool isContainName = prevPoseNames.contains(prevPose.name);

      if (prevPose.difficulty == user.level && !isContainName ) numOfPerformedLevelPoses++;

      prevPoseNames.add(prevPose.name);
    }

    for (Map jsonPose in YogaPoses) {
      final pose = Activity.fromDatabase(jsonPose);

      if (pose.difficulty == user.level) {
        numOfLevelPoses++;

        if( !(prevPoseNames.contains(pose.name)) ) {
          currLevelPosesNotPerformed.add(pose);
        }
      }

    }


    if (numOfLevelPoses == numOfPerformedLevelPoses) {
      user.level = user.level + 1;

      for (Map pose in YogaPoses) {
        if (pose["difficulty"] == user.level) {
          currLevelPosesNotPerformed.add(Activity.fromDatabase(pose));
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
    List<Activity> recommendedPoses = [];
    var random = Random();
    int randomIndex = random.nextInt(currLevelPosesNotPerformed.length);
    final randomNotPerformedPose = currLevelPosesNotPerformed[randomIndex];
    recommendedPoses.add(randomNotPerformedPose);

    //currLevelPosesNotPerformed.remove(recommendedPoses[0]);
    progressionNumTemp-= randomNotPerformedPose.difficulty;

    while(progressionNumTemp>0) {
      int randomIndex = random.nextInt(YogaPoses.length);
      final pose = Activity.fromDatabase(YogaPoses[randomIndex]);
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

  dynamic calculateAccuracy (List<bool> detections, UserModel user) {
    int numOfRightPoses =0;

    for(bool detection in detections) {
      if (detection == true) numOfRightPoses++;
    }

    double newPoseAccuracy = numOfRightPoses / detections.length;
    double newAccuracy;

    if (user.accuracy == -1) {
      newAccuracy = newPoseAccuracy;
      return newAccuracy.toInt();
    }

    else {
      newAccuracy = (user.accuracy* user.previousPosesNames.length + newPoseAccuracy.toInt()) / user.previousPosesNames.length+1;
      return newAccuracy.toInt();
    }

  }

  dynamic calculateSecondsSpent(List previousPoses) =>
      ExerciseConsts.exerciseTime * previousPoses.length;

}