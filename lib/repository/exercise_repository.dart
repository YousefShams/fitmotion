// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'dart:math';
import 'dart:core';
import '../model/angle_model.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';

//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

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

    double accuracy = (landmarks[ points[0] ].accuracy +
        landmarks[ points[1] ].accuracy + landmarks[ points[2] ].accuracy)/3;

    //print("${Angle(points[1], angle, accuracy: accuracy).name}: ${Angle(points[1], angle, accuracy: accuracy).value}");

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

  static AngleResult calculatePoseAngleResult(Angle userAngle, Angle? poseAngle) {
    if(poseAngle == null) return AngleResult(userAngle.name, 100, false, ActivityStatus.none);

    double difference = calculateAngleDifferences(poseAngle.value, userAngle.value);

    final accuracy = calculatePoseAccuracy(difference, poseAngle.index);

    bool isError = calculateError(accuracy, poseAngle.index);
    final status = isError ? ActivityStatus.poseFailed : ActivityStatus.poseSuccess;

    return AngleResult(poseAngle.name, accuracy, isError, status);
  }

  static bool isDirectionHorizontal(double direction) {
    const factor = 30;
    if(direction <= factor && direction >= 0) return true;
    else if(direction <= 360 && direction >= 360-factor) return true;
    else if(direction <= 180+factor && direction >= 180-factor) return true;
    return false;
  }

  static double calculateAngleDifferences(double first, double second) {
    double phi = ((first-second) % 360).abs();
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

  static double calculateDistanceBetweenTwoLandmarks(Landmark first, Landmark second) {
    double q1 = pow((second.y - first.y), 2).toDouble();
    double q2 = pow((second.x - first.x), 2).toDouble();
    return sqrt(q1+q2);
  }

  static Map<int,bool> checkIfSideMirrored(Map<int, Angle?> poseAngles, bool side) {
    Map<int,bool> isMirror = {};
    for(final index in ExerciseConsts.angelNames.keys.toList()) {
      isMirror[index] = false;
    }

    if(!side) {
      return isMirror;
    }

    else {
      poseAngles.forEach((index, angle) {
        if(index % 2 == 0) {

          final diff = (angle==null || poseAngles[index-1]==null) ? 0 :
          calculateAngleDifferences(poseAngles[index]!.value, poseAngles[index-1]!.value);

          if(diff < 15) isMirror[index] = true;
        }
      });
    }
    return isMirror;
  }


  dynamic calculateSecondsSpent(List<Activity> previousPoses) {
    int totalSeconds = 0;
    for (var pose in previousPoses) { totalSeconds += pose.time; }
    return totalSeconds;
  }


  DirectionType calculateDirectionType(List<Landmark> landmarks, poseDirectionType) {
    if(poseDirectionType == DirectionType.none) return DirectionType.none;

    const linePoints = ExerciseConsts.directionLine;
    if (max(linePoints.first, linePoints.last) < landmarks.length) {
      final direction= calculateDirection(linePoints, landmarks);
      final horizontal = isDirectionHorizontal(direction);
      return (horizontal) ? DirectionType.horizontal : DirectionType.vertical;
    }
    else {
      return poseDirectionType;
    }
  }


  static double calculatePoseAccuracyPercentage(Map<int, AngleResult> angleResults) {

    double poseAccuracy = 0;

    int len = angleResults.length;

    angleResults.forEach((angleIndex, angle) {
      if(!(angle.isError)) {
        if(angle.status != ActivityStatus.none) poseAccuracy += angle.accuracyPercentage;
        else len -= 1;
      }
    });


    poseAccuracy = (len > 0) ? poseAccuracy/len : 0;

    return poseAccuracy;
  }


  int updateTimesPerformed(currentScore, exerciseCounter, type, inRecommended) {
    if(!inRecommended) return 0;

    else {
      if(type == ActivityType.yoga) {
        return exerciseCounter + 1;
      }
      else {
        return currentScore~/ExerciseConsts.fitnessScoreAddFactor;
      }
    }
  }

}


