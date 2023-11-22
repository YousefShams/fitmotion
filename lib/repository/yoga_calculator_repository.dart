// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/correction_text.dart';
import 'package:onboarding/repository/base_exercise_calculator_repository.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/exercise_frame_result.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';


class YogaExerciseRepository implements BaseExerciseCalculatorRepository {

  final Map<int, Angle?> poseAngles;
  final DirectionType poseDirection;
  final bool side;

  YogaExerciseRepository(this.poseAngles, this.poseDirection, this.side);

  @override
  ExerciseFrameResult getResults(userAngles, directionType,
      ActivityStatus status, bool isUserSideInversed) {

    final ExerciseFrameResult result;

    final invertedAngles = CalculatorRepository.calculateInvertedAngles(poseAngles);

    if(isUserSideInversed) {
      final invertedAngleResults = calculateAllAnglesResult(userAngles, invertedAngles);
      result = ExerciseFrameResult(invertedAngleResults, invertedAngles);
    }
    else {
      final normalAngleResults = calculateAllAnglesResult(userAngles, poseAngles);
      result = ExerciseFrameResult(normalAngleResults, poseAngles);
    }

    if(poseDirection != directionType) {
      final errorResults = result.angleResults.map(
        (key, value) => MapEntry(key, AngleResult(value.name, 0, true,
            ActivityStatus.poseFailed, CorrectionText.invalidBodyDirection())
        )
      );
      return ExerciseFrameResult(errorResults, poseAngles);
    }
    return result;
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> isIndexHasMirror, bool? shouldMirror) {

    return angleResults;
    // if (shouldMirror == false) return angleResults;
    //
    // Map<int, AngleResult> purifiedAngles = {};
    //
    // angleResults.forEach((index, angleResult) {
    //
    //   if (index % 2 == 0) {
    //     final mirrorIndex = index - 1;
    //
    //     final isError = angleResult.isError || angleResults[mirrorIndex]!.isError;
    //
    //     if(isIndexHasMirror[index]! && isError
    //         && angleResult.accuracyPercentage!=null
    //         && angleResults[mirrorIndex]?.accuracyPercentage!=null)  {
    //
    //       final betterResult = (angleResult.accuracyPercentage! >
    //           angleResults[mirrorIndex]!.accuracyPercentage!)
    //           ? angleResult : angleResults[mirrorIndex]!;
    //
    //       final correctionString = betterResult.correctionString?.replaceFirst(
    //           "${betterResult.name.split(" ")[0]} ", "");
    //
    //       purifiedAngles[index] = AngleResult(angleResult.name,
    //           betterResult.accuracyPercentage, betterResult.isError,
    //           betterResult.status, correctionString);
    //
    //       purifiedAngles[mirrorIndex] = AngleResult(angleResults[mirrorIndex]!.name, betterResult.accuracyPercentage,
    //           betterResult.isError, betterResult.status, correctionString);
    //     }
    //
    //     else {
    //       purifiedAngles[index] = angleResult;
    //       purifiedAngles[mirrorIndex] = angleResults[mirrorIndex]!;
    //     }
    //   }
    //
    // });
    //
    // return purifiedAngles;
  }

  @override
  double calculateCurrentScore(Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus) {

    final resultsKeys = angleResults.keys.toList();

    for(final key in resultsKeys) {
      if(angleResults[key]!.isError) return 0;
    }

    final poseAccuracy = CalculatorRepository.calculateAccuracyPercentage(angleResults) ?? 0;

    final frameTime = DateTime.now().difference(frameStartTime).inMilliseconds;
    final double score = poseAccuracy/20.0 * frameTime/1000.0 *
        ExerciseConsts.yogaScoreMultiplier;
    return score;

  }

  @override
  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd}) {
    return CalculatorRepository.calculatePoseAngleResult(userAngle, startAngle,
        ExerciseConsts.yogaAngleThresholds);
  }

  @override
  Map<int, AngleResult> calculateAllAnglesResult(userAngles, Map<int,Angle?> angles, {endAngles}) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == angles.length) {
      angles.forEach((index, poseAngle) {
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

}