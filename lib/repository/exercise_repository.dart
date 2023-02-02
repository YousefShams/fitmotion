import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'dart:math';
import 'dart:core';
//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class ExerciseRepository {


  Map<int, Angle> getPoseAngles({
    required lShoulder, required rShoulder, required lElbow, required rElbow,
    required lWaist, required rWaist, required lKnee, required rKnee
  }) {
    return { 11: Angle(11, lShoulder),  13: Angle(13, lElbow), 12: Angle(12, rShoulder),
      14: Angle(14, rElbow), 23: Angle(23, lWaist), 25: Angle(25, lKnee),
      24: Angle(24, rWaist),  26: Angle(26, rKnee), };
  }

  Map<int, Angle> calculateAnglesFromLandmarks(List<Landmark> landmarks) {

    Map<int, Angle> angles = {};

    //List<int> points  => each 3 points to calculate angle from
    for (List<int> points in ExerciseConsts.points4AngleCalcs) {

      if (max(points.first, points.last) < landmarks.length) {
        double x1 = landmarks[ points[0] ].x; double y1 = landmarks[ points[0] ].y;
        double x2 = landmarks[ points[1] ].x; double y2 = landmarks[ points[1] ].y;
        double x3 = landmarks[ points[2] ].x; double y3 = landmarks[ points[2] ].y;

        double angle = ( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2) ) * 180 / pi; //angle equation

        if (angle.isNegative) angle += 360.0;
        if (points.first == 24 || points.first == 12) angle = 360.0 - angle;

        //Google's way to compute angles
        //double angle = (( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi).abs();
        //if(angle > 180.0) angle = 360 - angle;

        angles[points[1]] = Angle(points[1], angle);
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

        double errorPercentage = error * 100.0 / maxError;
        double accuracyPercentage = 100.0 - errorPercentage;
        bool isError = accuracyPercentage < ExerciseConsts.accuracyThreshold;

        anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracyPercentage, isError);
      });
    }

    return anglesResults;
  }

}


