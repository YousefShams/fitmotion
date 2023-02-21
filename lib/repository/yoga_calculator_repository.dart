import 'package:flutter/foundation.dart';

import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';

class YogaCalculatorRepository {

  //static dynamic invertedAngles = null;

  static Map<int, AngleResult> getAnglesResult(userAngles, poseAngles) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == poseAngles.length) {

      poseAngles.forEach((index, poseAngle) {

        double phi = ((poseAngle.value - userAngles[index]!.value) % 360).abs();       // This is either the distance or 360 - distance
        double error = phi > 180 ? 360 - phi : phi;

        double maxError = 180;
        double errorPercentage = error*ExerciseConsts.angleThresholds[index]/maxError;
        double accuracyPercentage = (100.0 - errorPercentage);



        bool isError = accuracyPercentage < ExerciseConsts.angleThresholds[index];



        anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracyPercentage, isError);
        debugPrint("${anglesResults[poseAngle.index]?.name} ACC angle: ${accuracyPercentage.round()}");
      });
    }

    return anglesResults;
  }

  static Map<int, AngleResult> processUserAngles(userAngles, poseAngles) {
    final angleResults = getAnglesResult(userAngles, poseAngles);
    final invertedAngles = getInvertedAngles(poseAngles);
    final invertedAngleResults = getAnglesResult(userAngles, invertedAngles);
    double totalAccuracy = 0;
    double totalAccuracyInverted = 0;
    angleResults.forEach((index, angle) { totalAccuracy+= angle.accuracyPercentage; });
    invertedAngleResults.forEach((index, angle) { totalAccuracyInverted+= angle.accuracyPercentage; });
    if(totalAccuracy > totalAccuracyInverted) return angleResults;
    return invertedAngleResults;
  }

  static Map<int,Angle> getInvertedAngles(Map<int,Angle> poseAngles) {
    //if(invertedAngles == null) {
      Map<int,Angle> result = {};
      poseAngles.forEach((index, angle) {
        double angleInverted = (angle.value - 360).abs();
        result[index] = Angle(index, angleInverted);
      });
      //invertedAngles = result;
      return result;
    //}
    //return invertedAngles;
  }

  // static Map<int, AngleResult> processUserAnglesBackup(userAngles, poseAngles) {
  //
  //   Map<int, AngleResult> anglesResults = {};
  //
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
  //       directionError = min(
  //           (poseAngle.direction-userAngles[index]!.direction).abs(),
  //           (360-max(poseAngle.direction, userAngles[index]!.direction)).abs()+
  //               min(poseAngle.direction, userAngles[index]!.direction)
  //       );
  //
  //
  //       double directionErrorPercentage = directionError*ExerciseConsts.directionsThresholds[index]/ maxError;
  //       double directionAccuracyPercentage = (100.0 - directionErrorPercentage);
  //       final accuracy = (directionAccuracyPercentage + accuracyPercentage)/2;
  //
  //
  //       bool isDirError = directionAccuracyPercentage < ExerciseConsts.directionsThresholds[index];
  //
  //       bool isAngleError = accuracyPercentage < ExerciseConsts.angleThresholds[index];
  //
  //       bool isError = isDirError || isAngleError;
  //
  //
  //       anglesResults[poseAngle.index] = AngleResult(poseAngle.name, accuracy, isError);
  //       //debugPrint("${anglesResults[poseAngle.index]?.name} ACC: ${accuracy.round()}");
  //     });
  //   }
  //
  //   return anglesResults;
  // }

}