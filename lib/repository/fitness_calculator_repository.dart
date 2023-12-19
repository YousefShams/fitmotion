// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:fitmotion/model/correction_text.dart';
import 'package:fitmotion/model/frame_angles_result.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/correction_type_enum.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import 'base_exercise_calculator_repository.dart';
import 'calculator_repository.dart';


class FitnessExerciseRepository extends BaseExerciseCalculatorRepository {
  
  final Map<int, Angle?> poseStartAngles;
  final Map<int, Angle?> poseEndAngles;
  final bool side;
  final List<double> directionVal;

  FitnessExerciseRepository(this.poseStartAngles, this.poseEndAngles,
      this.side, this.directionVal);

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
  FrameAnglesResult getFrameResults(Map<int,Angle> userAngles, bool isCorrectDirection,
      ActivityStatus status, bool isUserSideInversed) {

    Map<int,AngleResult> result;
    final Map<int, Angle?> destinationAngles;

    bool closerToEnd = isCloserToEnd(userAngles, poseStartAngles, endAngles:poseEndAngles);

    final Map<int,Angle?> startAngles;
    final Map<int,Angle?> endAngles;
    final isEndDestinationAngle = status==ActivityStatus.outOfRange && closerToEnd;

    if(!isUserSideInversed) {
      startAngles = poseStartAngles;
      endAngles = poseEndAngles;
    } else {
      startAngles = CalculatorRepository.calculateInvertedAngles(poseStartAngles);
      endAngles = CalculatorRepository.calculateInvertedAngles(poseEndAngles);
    }

    result = calculateAllAnglesResult(userAngles, startAngles, endAngles: endAngles);
    destinationAngles = isEndDestinationAngle ? endAngles : startAngles;
    result = purifyBodySides(side, isUserSideInversed, userAngles, startAngles,
        result, endAngles: endAngles);

    final errorResults = result.map((key, value) {
      final acc = (value.accuracyPercentage==null) ? null : 0.0;
      return MapEntry(key, AngleResult(value.name, acc, true,
         ActivityStatus.poseFailed, CorrectionText.invalidBodyDirection()));
    });

    if(!isCorrectDirection) {
      return FrameAnglesResult(errorResults, destinationAngles);
    }

    return FrameAnglesResult(result, destinationAngles);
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
      final isWidening = isFitnessAngleWidening(startAngle.value, fitnessEnd.value,
          userAngle.value, isExceedEnd);
      final correctionString = generateCorrectionString(isWidening, isExceedEnd, userAngle.name);
      return AngleResult(userAngle.name, 0, true, status, correctionString);
    }
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> mirror, bool? isCurrentSideRight, Map<int,bool> shouldMirrorResults) {

    if (isCurrentSideRight == null) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};


    angleResults.forEach((index, angleResult) {

      final isCurrentSideAngle = isCurrentSideRight ? index%2==0 : index%2!=0;
      if(isCurrentSideAngle) {
        final mirrorIndex = isCurrentSideRight ? index-1 : index+1;

        if(mirror[index] == true && mirror[mirrorIndex] == true
            && angleResult.accuracyPercentage!=null && shouldMirrorResults[mirrorIndex]!
            && angleResults[mirrorIndex]?.accuracyPercentage!=null) {

          final betterResult = angleResult;

          purifiedAngles[index] = AngleResult(angleResult.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status, betterResult.correctionText);

          purifiedAngles[mirrorIndex] = AngleResult(angleResults[mirrorIndex]!.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status, betterResult.correctionText);
        }

        else {
          purifiedAngles[index] = angleResult;
          purifiedAngles[mirrorIndex] = angleResults[mirrorIndex]!;
        }

      }
    });

    return purifiedAngles;
  }

  @override
  double calculateCurrentScore(double currentScore,
      Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus) {
    final double addFactor;
    if(currStatus == ActivityStatus.end) addFactor = ExerciseConsts.fitnessScoreAddFactor.toDouble();
    else { addFactor = 0; }
    return addFactor + currentScore;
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

    const startThreshold = 0.45;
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
    const endThreshold = 0.39;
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

  static bool isFitnessAngleWidening(double startAngle, double endAngle,
      double userAngle, bool isExceedEnd) {

    final userDiffFrom180 = CalculatorRepository.calculateAngleDifferences(userAngle, 180);
    final startDiffFrom180 = CalculatorRepository.calculateAngleDifferences(startAngle, 180);
    final endDiffFrom180 = CalculatorRepository.calculateAngleDifferences(endAngle, 180);
    return  userDiffFrom180 < ((isExceedEnd) ? endDiffFrom180 : startDiffFrom180);
  }

  static CorrectionText generateCorrectionString(bool isWidening, bool isExceedEnd, String angleName) {
    final angleOpeningType = isWidening ? CorrectionType.widen : CorrectionType.tighten; //"tightened" , "widened"
    final exceedStart = isExceedEnd ? false : true; // "ending" , "starting"

    return CorrectionText(true, angleOpeningType, null, null, exceedStart);
    //return "$angleName angle is $angleOpeningType much more than the $exceedType angle";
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

  @override
  Map<int, double> getAnglesCloseToEndPercentages(Map<int, Angle> userAngles,
      Map<int, AngleResult> angleResults, bool isUserInversed) {

    Map<int,double> results = userAngles.map((key, value) => MapEntry(key, 0));

    poseEndAngles.forEach((index, endAngle) {
      if(userAngles[index]!=null) {
        if(endAngle!=null) {
          if(angleResults[index]?.status == ActivityStatus.outOfRange) {
            results[index] = 0;
          }

          else {
            final endValue = isUserInversed ? CalculatorRepository.calculateInvertedAngle(endAngle).value : endAngle.value;
            final userEndDifference = CalculatorRepository.calculateAngleDifferences(
                userAngles[index]!.value, endValue);

            final startValue = isUserInversed ? CalculatorRepository.calculateInvertedAngle(poseStartAngles[index]!).value : poseStartAngles[index]!.value;
            final startEndDifference = CalculatorRepository.calculateAngleDifferences(
                startValue, endAngle.value);

            final maxError = startEndDifference<13 ? 180 : startEndDifference;

            final percentage = (1-min(userEndDifference/maxError,1)) * 100;

            results[index] = isUserInversed ? 100.0 - percentage : percentage.toDouble();
          }
        }
        else {
          results[index] = 100;
        }
      }
    });
    return results;

  }

  @override
  double getDestinationDirection(Map<int,Angle> userAngles, ActivityStatus status) {
    bool closerToEnd = isCloserToEnd(userAngles, poseStartAngles, endAngles:poseEndAngles);
    final isEndDestinationAngle = status==ActivityStatus.outOfRange && closerToEnd;
    return isEndDestinationAngle ? directionVal.last : directionVal.first;
  }

  @override
  PoseDetectionModel getModelType() => PoseDetectionModel.accurate;
}