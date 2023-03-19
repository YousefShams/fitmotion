// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/activity_direction_enum.dart';
import 'package:onboarding/model/activity_status_enum.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/activity_type_enum.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import 'base_exercise_calculator_repository.dart';
import 'exercise_repository.dart';


class FitnessExerciseRepository implements BaseExerciseExerciseRepository {
  
  final Map<int, Angle?> poseStartAngles;
  final Map<int, Angle?> poseEndAngles;
  final DirectionType poseDirection;
  final bool side;

  FitnessExerciseRepository(this.poseStartAngles, this.poseEndAngles, this.poseDirection, this.side);

  @override
  Map<int, AngleResult> calculateAllAnglesResult(userAngles, Map<int,Angle?> startAngles, {endAngles}) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == startAngles.length) {
      startAngles.forEach((index, startAngle) {

        final isFitness = isFitnessAngle(startAngle, endAngles[index]);

        if(isFitness) {
          anglesResults[index] = calculateAngleResult(userAngles[index]!, startAngle!, fitnessEnd:endAngles[index]!);
        }

        else {
          anglesResults[index] = CalculatorRepository.calculatePoseAngleResult(userAngles[index]!, startAngle);
        }

      });
    }

    return anglesResults;
  }


  @override
  Map<int, AngleResult> processUserAngles(userAngles, userDirection) {

    final startInverted = CalculatorRepository.calculateInvertedAngles(poseStartAngles);
    final endInverted = CalculatorRepository.calculateInvertedAngles(poseEndAngles);

    final results = calculateAllAnglesResult(userAngles, poseStartAngles, endAngles: poseEndAngles);
    final invertedResults = calculateAllAnglesResult(userAngles, startInverted, endAngles: endInverted);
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



  @override
  AngleResult calculateAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd}) {
    const errorThreshold = 0.75;
    final inRange = userInRange(startAngle!.value, fitnessEnd.value, userAngle.value, errorThreshold);
    final inStart = userInStart(startAngle.value, fitnessEnd.value, userAngle.value, errorThreshold);
    final inEnd = userInEnd(startAngle.value, fitnessEnd.value, userAngle.value, errorThreshold);


    final ActivityStatus status;
    if(!inRange && !inStart && !inEnd) status= ActivityStatus.outOfRange;
    else if(inRange && !inStart && !inEnd) status = ActivityStatus.inRange;
    else if(inEnd) status= ActivityStatus.end;
    else if(inStart) status= ActivityStatus.start;
    else status= ActivityStatus.inRange;

    if(status != ActivityStatus.outOfRange) {
      return AngleResult(userAngle.name, 100, false, status);
    }
    else {
      return AngleResult(userAngle.name, 0, true, status);
    }
  }


  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror) {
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


  @override
  double calculateCurrentScore(Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus) {
    if(currStatus == ActivityStatus.end) return ExerciseConsts.fitnessScoreAddFactor.toDouble();
    return 0;
  }

  @override
  bool isMirrored() {
    return CalculatorRepository.checkIfSideMirrored(poseStartAngles, side)
        && CalculatorRepository.checkIfSideMirrored(poseEndAngles, side);
  }

  static bool isFitnessAngle(Angle? start, Angle? end) {
    if(start==null || end==null) return false;

    final difference = CalculatorRepository.calculateAngleDifferences(start.value, end.value);
    const threshold = 20;
    if(difference < threshold) return false;
    return true;
  }


  @override
  ActivityStatus getInitialStatus() {
    return ActivityStatus.outOfRange;
  }

  @override
  ActivityType getType() {
    return ActivityType.fitness;
  }
  
  static bool userInRange(start,end,user, double threshold) {
    final difference = CalculatorRepository.calculateAngleDifferences(start,end);
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(user,start);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(user,end);
    final diffAfter = difference * (1+threshold);
    final userTotal = userStartDiff+userEndDiff;
    return userTotal <= diffAfter ? true : false;
  }

  static bool userInStart(double startAngle, double endAngle, double userAngle, double threshold) {

    const startThreshold = 0.515;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = CalculatorRepository.calculateAngleDifferences(startAngle,endAngle);
    final diffAfter = difference * (1+threshold);

    final diffFactor = difference * threshold * 0.5;
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(userAngle,endAngle);

    final double userStartDiffAfter;
    if(userEndDiff > difference) userStartDiffAfter = diffFactor - userStartDiff;
    else userStartDiffAfter = diffFactor + userStartDiff;




    return (userStartDiffAfter/diffAfter <= startThreshold) && inRange;
  }

  static bool userInEnd(double startAngle, double endAngle, double userAngle, double threshold) {
    const endThreshold = 0.3;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = CalculatorRepository.calculateAngleDifferences(startAngle,endAngle);
    final diffAfter = difference * (1+threshold);

    final diffFactor = difference * threshold * 0.5;
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(userAngle,endAngle);

    final double userEndDiffAfter;
    if(userStartDiff > difference) userEndDiffAfter = diffFactor - userEndDiff;
    else userEndDiffAfter = diffFactor + userEndDiff;


    return (userEndDiffAfter/diffAfter <= endThreshold) && inRange;
  }

}