// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/activity_direction_type.dart';
import 'package:onboarding/model/activity_status_enum.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/yoga_calculator_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/activity_type_enum.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';


class FitnessCalculatorRepository {

  static Map<int, AngleResult> processUserAngles(Map<int, Angle> userAngles,
      Map<int, Angle?> startAngles, Map<int, Angle?> endAngles, poseDirection, userDirection) {

    final startInverted = CalculatorRepository.calculateInvertedAngles(startAngles);
    final endInverted = CalculatorRepository.calculateInvertedAngles(endAngles);

    final results = getAngleResults(userAngles, startAngles, endAngles);
    final invertedResults = getAngleResults(userAngles, startInverted, endInverted);
    final errorResults = results.map((key, value) => MapEntry(key, AngleResult(value.name, 0, true, ActivityStatus.poseFailed)));

    if(poseDirection != DirectionType.none && poseDirection != userDirection) return errorResults;

    double totalAccuracy = 0;
    double totalAccuracyInverted = 0;

    results.forEach((index, angle) {
      if(angle.status != ActivityStatus.poseSuccess || angle.status != ActivityStatus.poseFailed)
        totalAccuracy+= angle.accuracyPercentage;
    });
    invertedResults.forEach((index, angle) {
      if(angle.status != ActivityStatus.poseSuccess || angle.status != ActivityStatus.poseFailed)
        totalAccuracyInverted+= angle.accuracyPercentage;
    });

    if(totalAccuracy > totalAccuracyInverted) return results;
    return invertedResults;
  }

  static Map<int, AngleResult> getAngleResults(Map<int, Angle> userAngles,
      Map<int, Angle?> startAngles, Map<int, Angle?> endAngles) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == startAngles.length) {
      startAngles.forEach((index, startAngle) {

        final isFitness = isFitnessAngle(startAngle, endAngles[index]);

        if(isFitness) {
          anglesResults[index] = calculateFitnessAngleResult(startAngle!, endAngles[index]!, userAngles[index]!);
        }

        else {
          anglesResults[index] = YogaCalculatorRepository.calculatePoseAngleResult(userAngles[index]!, startAngle);
        }

      });
    }

    return anglesResults;
  }


  static Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    if(!mirror) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};

    angleResults.forEach((index, angleResult) {

      if (index % 2 == 0) {
        final prevIndex = index - 1;

        if(angleResult.status != angleResults[prevIndex]!.status) {
          final AngleResult betterResult;

          if(angleResult.status == ActivityStatus.end || angleResults[prevIndex]!.status == ActivityStatus.end) {
            betterResult = AngleResult("", 100, false, ActivityStatus.end);
          }

          else if(angleResult.status == ActivityStatus.inRange || angleResults[prevIndex]!.status == ActivityStatus.inRange) {
            betterResult = AngleResult("", 100, false, ActivityStatus.inRange);
          }

          else if(angleResult.status == ActivityStatus.start || angleResults[prevIndex]!.status == ActivityStatus.start) {
            betterResult = AngleResult("", 100, false, ActivityStatus.start);
          }

          else if(angleResult.status == ActivityStatus.poseSuccess || angleResults[prevIndex]!.status == ActivityStatus.poseSuccess) {
            betterResult = AngleResult("", 100, false, ActivityStatus.poseSuccess);
          }

          else {
            betterResult = (angleResult.accuracyPercentage > angleResults[prevIndex]!.accuracyPercentage) ? angleResult : angleResults[prevIndex]!;
          }

          purifiedAngles[index] = AngleResult(angleResult.name, betterResult.accuracyPercentage, betterResult.isError, betterResult.status);
          purifiedAngles[prevIndex] = AngleResult(angleResults[prevIndex]!.name, betterResult.accuracyPercentage, betterResult.isError, betterResult.status);
        }
        else {
          purifiedAngles[index] = angleResult;
          purifiedAngles[prevIndex] = angleResults[prevIndex]!;
        }
      }

    });

    return purifiedAngles;
  }


  static bool isFitnessAngle(Angle? start, Angle? end) {
    if(start==null || end==null) return false;

    final difference = CalculatorRepository.calculateAngleDifferences(start.value, end.value);
    const threshold = 20;
    if(difference < threshold) return false;
    return true;
  }


  static AngleResult calculateFitnessAngleResult(Angle start, Angle end, Angle user) {
    const errorThreshold = 0.75;
    final inRange = CalculatorRepository.userInRange(start.value, end.value, user.value, errorThreshold);
    final inStart = CalculatorRepository.userInStart(start.value, end.value, user.value, errorThreshold);
    final inEnd = CalculatorRepository.userInEnd(start.value, end.value, user.value, errorThreshold);

    final ActivityStatus status;

    if(!inRange && !inStart && !inEnd) status= ActivityStatus.outOfRange;
    else if(inRange && !inStart && !inEnd) status = ActivityStatus.inRange;
    else if(inEnd) status= ActivityStatus.end;
    else if(inStart) status= ActivityStatus.start;
    else status= ActivityStatus.inRange;

    if(status != ActivityStatus.outOfRange) {
      return AngleResult(user.name, 100, false, status);
    }
    else {
      return AngleResult(user.name, 0, true, status);
    }
  }


  static double calculateCurrentScore(Map<int, AngleResult> angleResults, ActivityStatus currentStatus) {
    if(currentStatus == ActivityStatus.end) return ExerciseConsts.fitnessScoreAddFactor.toDouble();
    return 0;
  }

}