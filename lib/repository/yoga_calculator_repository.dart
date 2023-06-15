// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/repository/base_exercise_calculator_repository.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';


class YogaExerciseRepository implements BaseExerciseExerciseRepository {

  final Map<int, Angle?> poseAngles;
  final DirectionType poseDirection;
  final bool side;

  YogaExerciseRepository(this.poseAngles, this.poseDirection, this.side);

  @override
  Map<int, AngleResult> getResults(userAngles, directionType) {

    final angleResults = calculateAllAnglesResult(userAngles, poseAngles);

    final invertedAngles = CalculatorRepository.calculateInvertedAngles(poseAngles);
    final invertedAngleResults = calculateAllAnglesResult(userAngles, invertedAngles);


    double totalAccuracy = 0;
    double totalAccuracyInverted = 0;

    angleResults.forEach((index, angle) {
      if(!angle.isError)
      totalAccuracy+= 1;
    });
    invertedAngleResults.forEach((index, angle) {
      if(!angle.isError)
      totalAccuracyInverted+= 1;
    });

    if(poseDirection != directionType) {
      final errorResults = angleResults.map(
              (key, value) => MapEntry(key, AngleResult(value.name, 0, true,
                  ActivityStatus.poseFailed, "Please adjust the direction of your body"))
      );
      return errorResults;
    }

    else {
      if(totalAccuracy >= totalAccuracyInverted) return angleResults;
      else return invertedAngleResults;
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

        //final maxError = (angleResult.accuracyPercentage!=null && angleResults[prevIndex]?.accuracyPercentage!=null) ?
        //(angleResult.accuracyPercentage! - angleResults[prevIndex]!.accuracyPercentage!).abs() : 180;

        final isError = angleResult.isError || angleResults[prevIndex]!.isError;

        if( mirror[index]! && isError /*&& (maxError <= ExerciseConsts.purifyAngleThreshold)*/
          && angleResult.accuracyPercentage!=null && angleResults[prevIndex]?.accuracyPercentage!=null)  {
          final betterResult = (angleResult.accuracyPercentage! > angleResults[prevIndex]!.accuracyPercentage!) ? angleResult : angleResults[prevIndex]!;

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

    final resultsKeys = angleResults.keys.toList();
    for(final key in resultsKeys) {
      if(angleResults[key]!.isError) return 0;
    }

    final poseAccuracy = CalculatorRepository.calculateAccuracyPercentage(angleResults) ?? 0;

    final frameTime = DateTime.now().difference(frameStartTime).inMilliseconds;
    final double score = poseAccuracy/20.0 * frameTime/1000.0  *ExerciseConsts.yogaScoreMultiplier;
    return score;

  }

  @override
  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd}) {
    return CalculatorRepository.calculatePoseAngleResult(userAngle, startAngle, ExerciseConsts.yogaAngleThresholds);
  }

  @override
  Map<int, AngleResult> calculateAllAnglesResult(userAngles, Map<int,Angle?> angles, {endAngles}) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == angles.length) {
      angles.forEach((index, poseAngle) {
        anglesResults[index] = CalculatorRepository.calculatePoseAngleResult(userAngles[index], poseAngle, ExerciseConsts.yogaAngleThresholds);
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