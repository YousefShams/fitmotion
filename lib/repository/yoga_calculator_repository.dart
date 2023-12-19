// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:fitmotion/model/correction_text.dart';
import 'package:fitmotion/repository/base_exercise_calculator_repository.dart';
import 'package:fitmotion/repository/calculator_repository.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/frame_angles_result.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';

class YogaExerciseRepository extends BaseExerciseCalculatorRepository {

  final Map<int, Angle?> poseAngles;
  final bool side;
  final List<double> directionVal;

  YogaExerciseRepository(this.poseAngles, this.side, this.directionVal);

  @override
  FrameAnglesResult getFrameResults(userAngles, bool isCorrectDirection,
      ActivityStatus status, bool isUserSideInversed) {

    FrameAnglesResult result;

    final Map<int, Angle?> startAngles = (!isUserSideInversed) ? poseAngles
        :CalculatorRepository.calculateInvertedAngles(poseAngles);

    final angleResults = calculateAllAnglesResult(userAngles, startAngles);
    result = FrameAnglesResult(angleResults, startAngles);

    final purifiedSideResult = purifyBodySides(side, isUserSideInversed,
        userAngles, startAngles, result.angleResults);

    result = FrameAnglesResult(purifiedSideResult, result.destinationAngles);

    if(!isCorrectDirection) {
      final errorResults = result.angleResults.map(
        (key, value) => MapEntry(key, AngleResult(value.name, 0, true,
          ActivityStatus.poseFailed, CorrectionText.invalidBodyDirection())
        )
      );
      return FrameAnglesResult(errorResults, poseAngles);
    }
    return result;
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> mirror, bool? isCurrentSideRight,
      Map<int,bool> shouldMirrorResults) {

    if (isCurrentSideRight==null) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};

    angleResults.forEach((index, angleResult) {

      final isCurrentSideAngle = isCurrentSideRight ? index%2==0 : index%2!=0;
      if(isCurrentSideAngle) {
        final mirrorIndex = isCurrentSideRight ? index-1 : index+1;
        final isError= angleResult.isError || angleResults[mirrorIndex]!.isError;

        if(mirror[index]! && isError && shouldMirrorResults[mirrorIndex]!
            && angleResult.accuracyPercentage!=null
            && angleResults[mirrorIndex]?.accuracyPercentage!=null)  {

          final betterResult = angleResult;


          purifiedAngles[index] = AngleResult(angleResult.name,
              betterResult.accuracyPercentage, betterResult.isError,
              betterResult.status, betterResult.correctionText);

          purifiedAngles[mirrorIndex] = AngleResult(
              angleResults[mirrorIndex]!.name, betterResult.accuracyPercentage,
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

    final resultsKeys = angleResults.keys.toList();
    double addFactor = 0;

    for(final key in resultsKeys) {
      if(angleResults[key]!.isError) return currentScore;
    }

    final poseAccuracy = CalculatorRepository.calculateAccuracyPercentage(angleResults) ?? 0;

    final frameTime = DateTime.now().difference(frameStartTime).inMilliseconds;
    //print("${(1000/frameTime).round()} FPS");
    addFactor = poseAccuracy/20.0 * frameTime/1000.0 *
        ExerciseConsts.yogaScoreMultiplier;
    return addFactor + currentScore;

  }

  @override
  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd}) {
    return CalculatorRepository.calculatePoseAngleResult(userAngle, startAngle,
        ExerciseConsts.yogaAngleThresholds);
  }

  @override
  Map<int, AngleResult> calculateAllAnglesResult(userAngles,
      Map<int,Angle?> startAngles, {endAngles}) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == startAngles.length) {
      startAngles.forEach((index, poseAngle) {
        anglesResults[index] = CalculatorRepository.calculatePoseAngleResult(
            userAngles[index], poseAngle, ExerciseConsts.yogaAngleThresholds);
      });
    }

    return anglesResults;
  }

  @override
  Map<int,bool> isMirrored() {
    return CalculatorRepository.checkIfSideMirrored(poseAngles, side);
  }

  @override
  ActivityStatus getInitialStatus() {
    return ActivityStatus.poseFailed;
  }

  @override
  ActivityType getType() {
    return ActivityType.yoga;
  }

  @override
  Map<int, double> getAnglesCloseToEndPercentages(Map<int, Angle> userAngles,
      Map<int, AngleResult> angleResults, bool isUserInversed) {

    Map<int,double> results = userAngles.map((key, value) => MapEntry(key, 0));

    poseAngles.forEach((index, angle) {
      if(userAngles[index]!=null) {
        final inversedAngle = (angle!=null) ? CalculatorRepository.calculateInvertedAngle(angle): null;
        final angleValue = isUserInversed ? inversedAngle?.value : angle?.value;
        final difference = angleValue==null ? 0 : CalculatorRepository
            .calculateAngleDifferences(userAngles[index]!.value, angleValue);

        final double percentage = (1 - min(difference/180,1)) * 100;
        results[index] = percentage;
      }
    });
    return results;
  }

  @override
  double getDestinationDirection(Map<int, Angle> userAngles, ActivityStatus status) {
    return directionVal.first;
  }

  @override
  PoseDetectionModel getModelType() => PoseDetectionModel.accurate;
}