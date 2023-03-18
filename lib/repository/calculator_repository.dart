// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../data/exercises/poses_data.dart';
import '../model/angle_model.dart';
import '../model/landmark_model.dart';
import '../model/yoga_activity_model.dart';


class CalculatorRepository {

  static Angle calculateAngle(List<int> points, List<Landmark> landmarks) {

    double x1 = landmarks[ points[0] ].x;  double y1 = landmarks[ points[0] ].y;
    double x2 = landmarks[ points[1] ].x;  double y2 = landmarks[ points[1] ].y;
    double x3 = landmarks[ points[2] ].x;  double y3 = landmarks[ points[2] ].y;

    //Google's way to compute angles
    // double angle = (( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi).abs();
    // if(angle > 180.0) angle = 360 - angle;

    //my way to compute angles

    double angle = ( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi;
    if(angle < 0) angle += 360;

    double accuracy = (landmarks[ points[0] ].accuracy + landmarks[ points[1] ].accuracy + landmarks[ points[2] ].accuracy)/3;
    //Direction calculation
    // final xDifference = landmarks[points[2]].x - landmarks[points[1]].x;
    // final yDifference = landmarks[points[2]].y - landmarks[points[1]].y;
    // double direction = (atan2(yDifference, xDifference)) * 180.0/pi;
    // if(direction.isNegative) direction = 360 + direction;

    return Angle(points[1], angle, accuracy: accuracy);
  }

  static double calculateDirection(List<int> points, List<Landmark> landmarks) {
    //Direction calculation
    final xDifference = landmarks[points[1]].x - landmarks[points[0]].x;
    final yDifference = landmarks[points[1]].y - landmarks[points[0]].y;
    double direction = (atan2(yDifference, xDifference)) * 180.0/pi;
    if(direction.isNegative) direction = 360 + direction;
    return direction;
  }

  static bool isDirectionHorizontal(double direction) {
    const factor = 30;
    if(direction <= factor && direction >= 0) return true;
    else if(direction <= 360 && direction >= 360-factor) return true;
    else if(direction <= 180+factor && direction >= 180-factor) return true;
    return false;
  }

  static double calculateAngleDifferences(double startAngle, double endAngle) {
    double phi = ((startAngle-endAngle) % 360).abs();
    double error = phi > 180 ? 360 - phi : phi;
    return error;
  }

  static double calculatePoseAccuracy(double error, int angleIndex) {
    double maxError = 180;
    double errorPercentage = error*ExerciseConsts.angleThresholds[angleIndex]/maxError;
    double accuracyPercentage = (100.0 - errorPercentage);
    return accuracyPercentage;
  }

  static bool calculateError(double accuracy, int angleIndex) {
    return accuracy < ExerciseConsts.angleThresholds[angleIndex];
  }

  static bool userInRange(start,end,user, double threshold) {
    final difference = calculateAngleDifferences(start,end);
    final userStartDiff = calculateAngleDifferences(user,start);
    final userEndDiff = calculateAngleDifferences(user,end);
    final diffAfter = difference * (1+threshold);
    final userTotal = userStartDiff+userEndDiff;
    return userTotal <= diffAfter ? true : false;
  }

  static bool userInStart(double startAngle, double endAngle, double userAngle, double threshold) {

    const startThreshold = 0.515;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = calculateAngleDifferences(startAngle,endAngle);
    final diffAfter = difference * (1+threshold);

    final diffFactor = difference * threshold * 0.5;
    final userStartDiff = calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = calculateAngleDifferences(userAngle,endAngle);

    final double userStartDiffAfter;
    if(userEndDiff > difference) userStartDiffAfter = diffFactor - userStartDiff;
    else userStartDiffAfter = diffFactor + userStartDiff;




    return (userStartDiffAfter/diffAfter <= startThreshold) && inRange;
  }

  static bool userInEnd(double startAngle, double endAngle, double userAngle, double threshold) {
    const endThreshold = 0.3;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = calculateAngleDifferences(startAngle,endAngle);
    final diffAfter = difference * (1+threshold);

    final diffFactor = difference * threshold * 0.5;
    final userStartDiff = calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = calculateAngleDifferences(userAngle,endAngle);

    final double userEndDiffAfter;
    if(userStartDiff > difference) userEndDiffAfter = diffFactor - userEndDiff;
    else userEndDiffAfter = diffFactor + userEndDiff;


    return (userEndDiffAfter/diffAfter <= endThreshold) && inRange;
  }

  static Map<int, Angle?> calculateInvertedAngles(Map<int, Angle?> poseAngles) {

    Map<int,Angle?> result = {};
    poseAngles.forEach((index, angle) {
      if(angle != null) {
        double angleInverted = (angle.value - 360).abs();
        result[index] = Angle(index, angleInverted);
      }
      else {
        result[index] = null;
      }
    });

    return result;
  }

  static Angle calculateInvertedAngle(Angle poseAngle) {
    Angle result = Angle(poseAngle.index,(poseAngle.value - 360).abs());
    return result;
  }

  static List<int> getAnglePoints(Angle angle) {
    for(List<int> points in ExerciseConsts.points4AngleCalcs) {
      if(angle.index == points[1]) {
        return points;
      }
    }
    throw Exception("This angle index is not found in exercise constants");
  }

  static double calculateDistance(Landmark first, Landmark second) {
    double q1 = pow((second.y - first.y), 2).toDouble();
    double q2 = pow((second.x - first.x), 2).toDouble();
    return sqrt(q1+q2);
  }

  static bool checkIfSideMirrored(Map<int, Angle?> poseAngles, bool side) {
    if(!side) return false;
    bool mirror = true;
    poseAngles.forEach((index, angle) {
      if(index % 2 == 0) {
        final diff = (angle==null) ? 0 :calculateAngleDifferences(poseAngles[index]!.value, poseAngles[index-1]!.value);
        if(diff > 15) mirror = false;
      }
    });
    return mirror;
  }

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