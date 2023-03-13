// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:onboarding/model/activity_status_enum.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import '../model/activity_type_enum.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';

class YogaCalculatorRepository {

  static Map<int, AngleResult> calculateAnglesResult(userAngles, Map<int,Angle?> poseAngles) {

    Map<int, AngleResult> anglesResults = {};

    if (userAngles.length == poseAngles.length) {

      poseAngles.forEach((index, poseAngle) {
        anglesResults[index] = calculatePoseAngleResult(userAngles[index], poseAngle);
      });
    }

    return anglesResults;
  }


  static AngleResult calculatePoseAngleResult(Angle userAngle, Angle? poseAngle) {
    if(poseAngle == null) return AngleResult(userAngle.name, 100, false, ActivityStatus.poseSuccess);

    double difference = CalculatorRepository.calculateAngleDifferences(poseAngle.value, userAngle.value);

    final accuracy = CalculatorRepository.calculatePoseAccuracy(difference, poseAngle.index);

    bool isError = CalculatorRepository.calculateError(accuracy, poseAngle.index);

    final status = isError ? ActivityStatus.poseFailed : ActivityStatus.poseSuccess;

    return AngleResult(poseAngle.name, accuracy, isError, status);
  }


  static Map<int, AngleResult> processUserAngles(userAngles, poseAngles, poseDirectionType, directionType) {

    final angleResults = calculateAnglesResult(userAngles, poseAngles);

    final invertedAngles = CalculatorRepository.calculateInvertedAngles(poseAngles);
    final invertedAngleResults = calculateAnglesResult(userAngles, invertedAngles);

    double totalAccuracy = 0;
    double totalAccuracyInverted = 0;

    angleResults.forEach((index, angle) { totalAccuracy+= angle.accuracyPercentage; });
    invertedAngleResults.forEach((index, angle) { totalAccuracyInverted+= angle.accuracyPercentage; });
    final errorResults = angleResults.map((key, value) => MapEntry(key, AngleResult(value.name, 0, true, ActivityStatus.poseFailed)));

    if(poseDirectionType != directionType) return errorResults;

    else {
      if(totalAccuracy > totalAccuracyInverted) return angleResults;
      else return invertedAngleResults;
    }
  }


  static Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    if(!mirror) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};

    angleResults.forEach((index, angleResult) {

      if (index % 2 == 0) {
        final prevIndex = index - 1;
        final maxError = 100 - min(angleResult.accuracyPercentage,angleResults[prevIndex]!.accuracyPercentage);
        final isError = angleResult.isError || angleResults[prevIndex]!.isError;

        if((isError && (maxError <= ExerciseConsts.purifyAngleThreshold))) {
          final betterResult = (angleResult.accuracyPercentage > angleResults[prevIndex]!.accuracyPercentage) ? angleResult : angleResults[prevIndex]!;
          purifiedAngles[index] = AngleResult(angleResult.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status);
          purifiedAngles[prevIndex] = AngleResult(angleResults[prevIndex]!.name, betterResult.accuracyPercentage,
              betterResult.isError, betterResult.status);
        }

        else {
          purifiedAngles[index] = angleResult;
          purifiedAngles[prevIndex] = angleResults[prevIndex]!;
        }
      }

    });

    return purifiedAngles;
  }


  static double calculateCurrentScore(Map<int, AngleResult> angleResults, DateTime frameStartTime) {

    final poseAccuracy = ExerciseRepository.calculatePoseAccuracyPercentage(angleResults);

    if(poseAccuracy < ExerciseConsts.accuracyThreshold) { return 0; }

    else {
      final frameTime = DateTime.now().difference(frameStartTime).inMilliseconds;
      final double score = poseAccuracy/20.0 * frameTime/1000.0 *ExerciseConsts.yogaScoreMultiplier;
      debugPrint("Score: $score");
      return score;
    }

  }

}