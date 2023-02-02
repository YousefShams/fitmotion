import 'dart:math';

import 'package:onboarding/model/user_model.dart';

import '../model/activity_model.dart';
import '../shared/constants/poses_data.dart';

class UserCalculatorRepository {

  List<Activity> calculateProgression(UserModel user) {

    //Checking current level
    int numOfCurrUserLevelPoses = 0;
    int numOfCurrLevelPoses = 0;

    List<String> prevPoseNames = [];
    List<Activity> currLevelPosesNotPerformed = [];

    for (Activity prevPose in user.previousPoses) {

      bool isContainName = prevPoseNames.contains(prevPose.name);

      if (prevPose.difficulty == user.level && !isContainName ) {
        numOfCurrUserLevelPoses++;
      }

      prevPoseNames.add(prevPose.name);
    }

    for (Map pose in YogaPoses) {
      if (pose["difficulty"] == user.level) {
        numOfCurrLevelPoses++;

        if( !(prevPoseNames.contains(pose["name"])) ) {
          currLevelPosesNotPerformed.add(Activity.fromDatabase(pose));
        }
      }

    }

    if (numOfCurrLevelPoses == numOfCurrUserLevelPoses) {
      user.level = user.level + 1;

      for (Map pose in YogaPoses) {
        if (pose["difficulty"] == user.level) {
          currLevelPosesNotPerformed.add(Activity.fromDatabase(pose));
        }
      }
    }


    //Calculate Progression Number
    int progressionNum = 1;

    for (var pose in user.previousPoses) {
      progressionNum += pose.difficulty;
    }

    //Calculate Recommended Poses
    num temp = progressionNum;
    List<Activity> recommendedPoses = [];
    var random = Random();
    int randomIndex = random.nextInt(currLevelPosesNotPerformed.length);
    recommendedPoses.add(currLevelPosesNotPerformed[randomIndex]);

    //currLevelPosesNotPerformed.remove(recommendedPoses[0]);
    temp-= user.level;

    while(temp>0) {
      int randomIndex = random.nextInt(YogaPoses.length);
      if (YogaPoses[randomIndex]["difficulty"] <= user.level) {
        recommendedPoses.add(Activity.fromDatabase(YogaPoses[randomIndex]));
        temp-= YogaPoses[randomIndex]["difficulty"];
      }
    }

    return recommendedPoses;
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
      newAccuracy = (user.accuracy* user.previousPoses.length + newPoseAccuracy.toInt()) / user.previousPoses.length+1;
      return newAccuracy.toInt();
    }
  }

  dynamic calculateSecondsSpent(List previousPoses) {return 20 * previousPoses.length;}

}