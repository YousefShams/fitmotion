// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/exercise_frame_result.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import 'base_exercise_calculator_repository.dart';
import 'calculator_repository.dart';


class FitnessExerciseRepository implements BaseExerciseCalculatorRepository {
  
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
          anglesResults[index] = calculateExerciseAngleResult(
              userAngles[index]!, startAngle!, fitnessEnd:endAngles[index]!);
        }

        else {
          anglesResults[index] = CalculatorRepository.calculatePoseAngleResult(
              userAngles[index]!, startAngle, ExerciseConsts.fitnessAngleThresholds);
        }

      });
    }

    return anglesResults;
  }

  @override
  ExerciseFrameResult getResults(Map<int,Angle> userAngles, userDirection,
      ActivityStatus status, bool isUserSideInversed) {

    final startInverted = CalculatorRepository.calculateInvertedAngles(poseStartAngles);
    final endInverted = CalculatorRepository.calculateInvertedAngles(poseEndAngles);
    final Map<int,AngleResult> result;
    final Map<int, Angle?> destinationAngles;
    bool closerToEnd = isCloserToEnd(userAngles, poseStartAngles, endAngles: poseEndAngles);
    final isEndDestinationAngle = status==ActivityStatus.start ||
        (status==ActivityStatus.outOfRange && closerToEnd);

    if(!isUserSideInversed) {
      result = calculateAllAnglesResult(userAngles, poseStartAngles, endAngles: poseEndAngles);
      destinationAngles = isEndDestinationAngle ? poseEndAngles : poseStartAngles;
    } else {
      result = calculateAllAnglesResult(userAngles, startInverted, endAngles: endInverted);
      destinationAngles = isEndDestinationAngle ? endInverted : startInverted;
    }

    final errorResults = result.map((key, value) {
      final acc = (value.accuracyPercentage==null) ? null : 0.0;
      return MapEntry(key, AngleResult(value.name, acc, true,
          ActivityStatus.poseFailed, "Please adjust your body direction"));
    });

    if(poseDirection != DirectionType.none && poseDirection != userDirection) {
      return ExerciseFrameResult(errorResults, destinationAngles);
    }

    return ExerciseFrameResult(result, destinationAngles);
  }


  @override
  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd}) {

    if(userAngle.predAccuracy < 25)
      return AngleResult(userAngle.name,null,true,ActivityStatus.outOfRange,null);


    final diff = CalculatorRepository.calculateAngleDifferences(
        startAngle!.value,fitnessEnd.value);

    const factor = 0.008;
    final thresh = (180-diff) * factor;
    final errorThreshold = thresh * (1+ (thresh / (diff/23)));
    final inRange = userInRange(startAngle.value, fitnessEnd.value, userAngle.value, errorThreshold);
    final inStart = userInStart(startAngle.value, fitnessEnd.value, userAngle.value, errorThreshold);
    final inEnd = userInEnd(startAngle.value, fitnessEnd.value, userAngle.value, errorThreshold);

    ActivityStatus status;
    if(!inRange && !inStart && !inEnd) { status= ActivityStatus.outOfRange; }
    else if(inRange && !inStart && !inEnd) { status = ActivityStatus.inRange; }
    else if(inEnd) { status= ActivityStatus.end;}
    else if(inStart) { status= ActivityStatus.start; }
    else { status= ActivityStatus.inRange; }

    if(status != ActivityStatus.outOfRange) return AngleResult(userAngle.name,100,false,status,null);

    else {
      final isExceedEnd = exceedsEnd(startAngle.value, fitnessEnd.value,
          userAngle.value, errorThreshold);
      final isWidening = isFitnessAngleWidening(startAngle.value, fitnessEnd.value);
      final correctionString = generateCorrectionString(isWidening, isExceedEnd, userAngle.name);
      return AngleResult(userAngle.name, 0, true, status, correctionString);
    }
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> mirror, bool? shouldMirror) {

    if (shouldMirror == false) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};


    angleResults.forEach((index, angleResult) {

      if (index % 2 == 0) {
        final prevIndex = index - 1;

        if(mirror[index] == true && mirror[prevIndex] == true && angleResult.accuracyPercentage!=null
            && angleResults[prevIndex]?.accuracyPercentage!=null
        ) {
          final AngleResult betterResult;

          if(angleResult.status == ActivityStatus.end || angleResults[prevIndex]!.status == ActivityStatus.end) {
            betterResult = const AngleResult("", 100, false, ActivityStatus.end, null);
          }

          else if(angleResult.status == ActivityStatus.inRange || angleResults[prevIndex]!.status == ActivityStatus.inRange) {
            betterResult = const AngleResult("", 100, false, ActivityStatus.inRange, null);
          }

          else if(angleResult.status == ActivityStatus.start || angleResults[prevIndex]!.status == ActivityStatus.start) {
            betterResult = const AngleResult("", 100, false, ActivityStatus.start, null);
          }

          else if(angleResult.status == ActivityStatus.poseSuccess || angleResults[prevIndex]!.status == ActivityStatus.poseSuccess) {
            betterResult = const AngleResult("", 100, false, ActivityStatus.poseSuccess, null);
          }

          else {
            betterResult = (angleResult.accuracyPercentage! > angleResults[prevIndex]!.accuracyPercentage!) ? angleResult : angleResults[prevIndex]!;
          }

          final correctionString = betterResult.correctionString?.replaceFirst("${betterResult.name.split(" ")[0]} ", "");


          purifiedAngles[index] = AngleResult(angleResult.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status, correctionString);

          purifiedAngles[prevIndex] = AngleResult(angleResults[prevIndex]!.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status, correctionString);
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
  Map<int,bool> isMirrored() {
    final isMirrorStart = CalculatorRepository.checkIfSideMirrored(poseStartAngles, side);
    final isMirrorEnd = CalculatorRepository.checkIfSideMirrored(poseEndAngles, side);
    Map<int,bool> isMirror = {};

    for(final index in ExerciseConsts.angelNames.keys.toList()) {

      if(isMirrorStart[index]==true && isMirrorEnd[index]==true) {
        isMirror[index] = true;
      }

      else { isMirror[index] = false; }
    }
    return isMirror;
  }

  static bool isFitnessAngle(Angle? start, Angle? end) {
    if(start==null || end==null) return false;

    final difference = CalculatorRepository.calculateAngleDifferences(start.value, end.value);
    const threshold = 12;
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

    const startThreshold = 0.48;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = CalculatorRepository.calculateAngleDifferences(startAngle,endAngle);
    //final diffAfter = difference * (1+threshold);

    final diffFactor = difference * threshold * 0.5;
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(userAngle,endAngle);

    final double userStartDiffAfter;
    if(userEndDiff > difference) userStartDiffAfter = diffFactor - userStartDiff;
    else userStartDiffAfter = diffFactor + userStartDiff;

    final maxStartDiff = diffFactor + (difference*startThreshold);

    return (userStartDiffAfter <= maxStartDiff) && inRange;
  }

  static bool userInEnd(double startAngle, double endAngle, double userAngle, double threshold) {
    const endThreshold = 0.36;
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final difference = CalculatorRepository.calculateAngleDifferences(startAngle,endAngle);
    //final diffAfter = difference * (1+threshold);

    final startEndDifference = difference * threshold * 0.5;
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(userAngle,endAngle);

    final double userEndDiffAfter;
    if(userStartDiff > difference) userEndDiffAfter = startEndDifference - userEndDiff;
    else userEndDiffAfter = startEndDifference + userEndDiff;
    final maxEndDiff = startEndDifference + (difference*endThreshold);

    return userEndDiffAfter <= maxEndDiff && inRange;
  }

  static bool exceedsEnd(double startAngle, double endAngle, double userAngle, double threshold) {
    final inRange = userInRange(startAngle,endAngle,userAngle, threshold);
    final userStartDiff = CalculatorRepository.calculateAngleDifferences(userAngle,startAngle);
    final userEndDiff = CalculatorRepository.calculateAngleDifferences(userAngle,endAngle);
    return userEndDiff < userStartDiff && !inRange;
  }

  static bool isFitnessAngleWidening(double startAngle, double endAngle) {
    final startDiffFrom180 = CalculatorRepository.calculateAngleDifferences(startAngle, 180);
    final endDiffFrom180 = CalculatorRepository.calculateAngleDifferences(endAngle, 180);
    return endDiffFrom180 < startDiffFrom180;
  }

  static String generateCorrectionString(bool isWidening, bool isExceedEnd, String angleName) {
    String angleOpeningType = isWidening ? "widened" : "tightened";
    String exceedType = isExceedEnd ? "ending" : "starting";

    return "$angleName angle is $angleOpeningType much more than the $exceedType angle";
  }

  bool isCloserToEnd(userAngles, Map<int,Angle?> startAngles, {endAngles}) {
    double startAnglesAccuracy = 0;
    double endAnglesAccuracy = 0;

    if (userAngles.length == startAngles.length) {
      startAngles.forEach((index, startAngle) {
        startAnglesAccuracy += CalculatorRepository.calculatePoseAngleResult(
            userAngles[index]!, startAngle, ExerciseConsts.fitnessAngleThresholds).accuracyPercentage??0;
      });
      endAngles.forEach((index, endAngle) {
        endAnglesAccuracy+= CalculatorRepository.calculatePoseAngleResult(
            userAngles[index]!, endAngle, ExerciseConsts.yogaAngleThresholds).accuracyPercentage??0;
      });
    }

    return endAnglesAccuracy >= startAnglesAccuracy;
  }
}