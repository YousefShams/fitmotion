import 'dart:math';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';

class YogaCalculatorRepository {

  static Map<int, AngleResult> processUserAngles(userAngles, poseAngles) {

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
        //debugPrint("${anglesResults[poseAngle.index]?.name} ACC: ${accuracy.round()}");
      });
    }

    return anglesResults;
  }

}