import 'dart:math';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';

class FitnessCalculatorRepository {

  static Map<int, AngleResult> processUserAngles
      (Map<int, Angle> userAngles, Map<int, Angle> startAngles, Map<int, Angle> endAngles) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == startAngles.length) {

      startAngles.forEach((index, startAngle) {

      });
    }

    return anglesResults;
  }

  // static bool _isMovingAngle(double startAngleVal, double endAngleVal) {
  //   double diff = (startAngleVal - startAngleVal).abs();
  //   double factor = 20;
  //   if(diff > factor) return true;
  //   return false;
  // }
  //
  // static void processMovingAngle(double startAngleVal, double endAngleVal) {
  //   double rangeStart =
  //       (min(startAngleVal, endAngleVal) - ((100-ExerciseConsts.accuracyThreshold)*180/100)).abs();
  //   double rangeEnd =
  //       (max(startAngleVal, endAngleVal) + ((100-ExerciseConsts.accuracyThreshold)*180/100)).abs();
  //
  //   //if(rangeEnd > 180) rangeEnd
  // }
}