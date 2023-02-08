import 'package:flutter/foundation.dart';
import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'dart:math';
import 'dart:core';
//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class ExerciseRepository {

  Map<int, Angle> calculateAnglesFromLandmarks(List<Landmark> landmarks) {

    Map<int, Angle> angles = {};

    //List<int> points  => each 3 points to calculate angle from
    for (List<int> points in ExerciseConsts.points4AngleCalcs) {

      if ( max(points.first, points.last) < landmarks.length) {
        double x1 = landmarks[ points[0] ].x;  double y1 = landmarks[ points[0] ].y;
        double x2 = landmarks[ points[1] ].x;  double y2 = landmarks[ points[1] ].y;
        double x3 = landmarks[ points[2] ].x;  double y3 = landmarks[ points[2] ].y;

        //Google's way to compute angles
        double angle = (( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi).abs();
        if(angle > 180.0) angle = 360 - angle;

        //Direction calculation
        final xDifference = landmarks[points[2]].x - landmarks[points[1]].x;
        final yDifference = landmarks[points[2]].y - landmarks[points[1]].y;
        double direction = (atan2(yDifference, xDifference)) * 180.0/pi;
        if(direction.isNegative) direction = 360 + direction;

        angles[points[1]] = Angle(points[1], angle, direction);
        if(angles[points[1]]?.name == "Right elbow") debugPrint("${angles[points[1]]?.name}: $direction");

      }
    }

    return angles;
  }


  Map<int, AngleResult> processUserAngles(Map<int, Angle> userAngles, Map<int, Angle>poseAngles) {

    Map<int, AngleResult> anglesResults = {};
    if (userAngles.length == poseAngles.length) {

      poseAngles.forEach((index, poseAngle) {
        double error = (poseAngle.value - userAngles[index]!.value).abs();
        double maxError = 180;
        double errorPercentage = error*ExerciseConsts.angleThresholds[index]/maxError;
        double accuracyPercentage = (100.0 - errorPercentage);

        double directionError = 0;

        directionError = min(
            (poseAngle.direction-userAngles[index]!.direction).abs(),
            (360-max(poseAngle.direction, userAngles[index]!.direction)).abs()+
          min(poseAngle.direction, userAngles[index]!.direction)
        );


        double directionErrorPercentage = directionError*ExerciseConsts.directionsThresholds[index]/ maxError;
        double directionAccuracyPercentage = (100.0 - directionErrorPercentage);
        final accuracy = (directionAccuracyPercentage + accuracyPercentage)/2;


        bool isDirError = directionAccuracyPercentage < ExerciseConsts.directionsThresholds[index];

        bool isAngleError = accuracyPercentage < ExerciseConsts.angleThresholds[index];

        bool isError = isDirError || isAngleError;

        anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracy, isError);
        debugPrint("${anglesResults[poseAngle.index]?.name} ACC: ${accuracy.round()}");

      });
    }

    return anglesResults;
  }

  // Map<int, AngleResult> processUserAngles(Map<int, Angle> userAngles, Map<int, Angle>poseAngles) {
  //
  //   Map<int, AngleResult> anglesResults = {};
  //   if (userAngles.length == poseAngles.length) {
  //
  //     poseAngles.forEach((index, poseAngle) {
  //       double error = (poseAngle.value - userAngles[index]!.value).abs();
  //       double maxError = 180;
  //       double errorPercentage = error*ExerciseConsts.angleThresholds[index]/maxError;
  //       double accuracyPercentage = (100.0 - errorPercentage);
  //
  //       // double directionError = 0;
  //       //
  //       // directionError = min((poseAngle.direction-userAngles[index]!.direction).abs(),
  //       //     (poseAngle.direction-180).abs()+userAngles[index]!.direction);
  //       //
  //       //
  //       // double directionErrorPercentage = directionError*ExerciseConsts.directionsThresholds[index]/ maxError;
  //       // double directionAccuracyPercentage = (100.0 - directionErrorPercentage);
  //       //
  //       // final accuracy = /*(accuracyPercentage +*/ directionAccuracyPercentage/*) /2*/;
  //       //
  //       // bool isError = accuracy < ExerciseConsts.directionsThresholds[index];
  //       //
  //       // //bool isError = accuracy < ExerciseConsts.totalAccuracyThreshold;
  //       bool isError = accuracyPercentage < ExerciseConsts.accuracyThreshold;
  //       anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracyPercentage, isError);
  //       debugPrint("${anglesResults[poseAngle.index]?.name} ACC: ${accuracyPercentage.round()}");
  //
  //     });
  //   }
  //
  //   return anglesResults;
  // }

  // Map<int, AngleResult> processUserAngles(Map<int, Angle> userAngles, Map<int, Angle>poseAngles) {
  //
  //   Map<int, AngleResult> anglesResults = {};
  //   if (userAngles.length == poseAngles.length) {
  //
  //     poseAngles.forEach((index, poseAngle) {
  //       double error = (poseAngle.value - userAngles[index]!.value).abs();
  //       double maxError = 180;
  //       double errorPercentage = error*ExerciseConsts.angleThresholds[index]/maxError;
  //       double accuracyPercentage = (100.0 - errorPercentage);
  //
  //       double directionError = 0;
  //
  //       directionError = min((poseAngle.direction-userAngles[index]!.direction).abs(),
  //           (poseAngle.direction-180).abs()+userAngles[index]!.direction);
  //
  //
  //       double directionErrorPercentage = directionError*ExerciseConsts.directionsThresholds[index]/ maxError;
  //       double directionAccuracyPercentage = (100.0 - directionErrorPercentage);
  //
  //       final accuracy = /*(accuracyPercentage +*/ directionAccuracyPercentage/*) /2*/;
  //
  //       bool isError = accuracy < ExerciseConsts.directionsThresholds[index];
  //
  //       //bool isError = accuracy < ExerciseConsts.totalAccuracyThreshold;
  //       //bool isError = accuracyPercentage < ExerciseConsts.accuracyThreshold;
  //       anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracy, isError);
  //       debugPrint("${anglesResults[poseAngle.index]?.name} ACC: ${accuracy.round()}");
  //
  //     });
  //   }
  //
  //   return anglesResults;
  // }


  double calculatePoseAccuracyPercentage(Map<int, AngleResult> angleResults) {

    double poseAccuracy = 0;

    int len = angleResults.length;

    angleResults.forEach((angleIndex, angle) {
      if(!(angle.isError)) poseAccuracy+= angle.accuracyPercentage;
    });


    poseAccuracy = (len > 0) ? poseAccuracy/len : 0;

    return poseAccuracy;
  }


  double calculateCurrentScore(double poseAccuracy, DateTime frameStartTime) {

    if(poseAccuracy < ExerciseConsts.totalAccuracyThreshold) { return 0; }

    else {
      final frameTime = DateTime.now().difference(frameStartTime).inMilliseconds;
      final double score = poseAccuracy/20.0 * frameTime/1000.0;
      debugPrint("Score: $score");

      return score;
    }

  }

}


