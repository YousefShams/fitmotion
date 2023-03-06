// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/activity_status_enum.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/yoga_calculator_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';

class FitnessCalculatorRepository {

  static Map<int, AngleResult> processUserAngles
      (Map<int, Angle> userAngles, Map<int, Angle> startAngles, Map<int, Angle> endAngles) {

    final startInverted = CalculatorRepository.calculateInvertedAngles(startAngles);
    final endInverted = CalculatorRepository.calculateInvertedAngles(endAngles);

    final results = getAngleResults(userAngles, startAngles, endAngles);
    final invertedResults = getAngleResults(userAngles, startInverted, endInverted);

    double totalAccuracy = 0;
    double totalAccuracyInverted = 0;

    results.forEach((index, angle) { totalAccuracy+= angle.accuracyPercentage; });
    invertedResults.forEach((index, angle) { totalAccuracyInverted+= angle.accuracyPercentage; });

    if(totalAccuracy > totalAccuracyInverted) return results;
    return invertedResults;
  }

  static Map<int, AngleResult> getAngleResults(
      Map<int, Angle> userAngles, Map<int, Angle> startAngles, Map<int, Angle> endAngles) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == startAngles.length) {
      startAngles.forEach((index, startAngle) {

        final isFitness = isFitnessAngle(startAngle, endAngles[index]!);

        if(isFitness) {
          anglesResults[index] = calculateFitnessAngleResult(startAngle, endAngles[index]!, userAngles[index]!);
        }

        else {
          anglesResults[index] = YogaCalculatorRepository.calculatePoseAngleResult(userAngles[index]!, startAngle);
        }

      });
    }

    return anglesResults;
  }




  static bool isFitnessAngle(Angle start, Angle end) {
    final difference = CalculatorRepository.calculateAngleDifferences(start.value, end.value);
    const threshold = 20;
    if(difference < threshold) return false;
    return true;
  }



  static AngleResult calculateFitnessAngleResult(Angle start, Angle end, Angle user) {
    const errorThreshold = 0.2;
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
    return AngleResult(user.name, 0, true, status);
  }

  static double calculateCurrentScore(Map<int, AngleResult> angleResults, ActivityStatus currentStatus) {
    if(currentStatus == ActivityStatus.end) return ExerciseConsts.fitnessScoreAddFactor.toDouble();
    return 0;
  }

}