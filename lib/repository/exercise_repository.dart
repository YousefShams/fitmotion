// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/activity_type_enum.dart';
import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'dart:math';
import 'dart:core';
import '../model/activity_direction_type.dart';
import '../model/activity_status_enum.dart';

//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class ExerciseRepository {

  Map<int, Angle> calculateAnglesFromLandmarks(List<Landmark> landmarks) {

    Map<int, Angle> angles = {};

    //List<int> points  => each 3 points to calculate angle from

    for (List<int> points in ExerciseConsts.points4AngleCalcs) {
      if (max(points.first, points.last) < landmarks.length) {
        angles[points[1]] = CalculatorRepository.calculateAngle(points, landmarks);
      }
    }
    return angles;
  }


  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    if(!mirror) return angleResults;

    Map<int, AngleResult> purifiedAngles = {};

    angleResults.forEach((index, angleResult) {

      if (index % 2 == 0) {
        final prevIndex = index - 1;
        final maxError = 100 - min(angleResult.accuracyPercentage,angleResults[prevIndex]!.accuracyPercentage);
        final isError = angleResult.isError || angleResults[prevIndex]!.isError;

        if((isError && (maxError <= ExerciseConsts.purifyAngleThreshold) && type == ActivityType.yoga)
          || (isError && type == ActivityType.fitness)
        ) {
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

  // Map<int, Angle> purifyAngles(Map<int, Angle> angles, Map<int, Angle> poseAngles, List<Landmark> landmarks, bool side) {
  //
  //   if(!side) return angles;
  //
  //   Map<int, Angle> purifiedAngles = {};
  //
  //   angles.forEach((index, angle) {
  //
  //     if (angle.index < landmarks.length) {
  //       if (index % 2 == 0) {
  //         final prevIndex = index-1;
  //
  //         final firstError = CalculatorRepository.calculateAngleDifferences(poseAngles[index]!.value, angle.value);
  //         final firstError = CalculatorRepository.calculateAngleDifferences(poseAngles[prevIndex]!.value, angle.value);
  //         final betterAngle = (angle.accuracy > angles[prevIndex]!.accuracy) ? angle : angles[prevIndex]!;
  //         final minAngleAccuracy = min(angles[prevIndex]!.accuracy, angles[index]!.accuracy);
  //
  //
  //         final diff = CalculatorRepository.calculateDistance(landmarks[index], landmarks[prevIndex]);
  //         final n = (landmarks[11].accuracy > landmarks[12].accuracy) ? 0 : 1;
  //
  //         final bodyDistance=CalculatorRepository.calculateDistance(landmarks[11+n], landmarks[23+n]);
  //         final diffPercentage = (diff/bodyDistance) * 100;
  //         print("Angle ${angles[index]!.name} distance: $diffPercentage");
  //
  //
  //         if( minAngleAccuracy <= ExerciseConsts.purifyAngleThreshold
  //           && diffPercentage <= ExerciseConsts.purifyDistanceThreshold
  //         ) {
  //           purifiedAngles[index] = Angle(index, betterAngle.value, accuracy: betterAngle.accuracy);
  //           purifiedAngles[prevIndex] = Angle(prevIndex, betterAngle.value, accuracy: betterAngle.accuracy);
  //         }
  //
  //         else {
  //           purifiedAngles[index] = angles[index]!;
  //           purifiedAngles[prevIndex] = angles[prevIndex]!;
  //         }
  //
  //       }
  //     }
  //
  //   });
  //
  //   return purifiedAngles;
  // }


  // Map<int, Angle> purifyAngles2(Map<int, Angle> angles, List<Landmark> landmarks) {
  //
  //   Map<int, Angle> purifiedAngles = {};
  //
  //   angles.forEach((index, angle) {
  //
  //     if (angle.index < landmarks.length) {
  //       if (index % 2 == 0) {
  //
  //         final betterAngle = (angle.accuracy > angles[index - 1]!.accuracy) ? angle : angles[index - 1]!;
  //         final prevIndex = index-1;
  //         final anglePoints = CalculatorRepository.getAnglePoints(angles[index]!);
  //         final neighbourAnglePoints = CalculatorRepository.getAnglePoints(angles[prevIndex]!);
  //         bool isDifferent = false;
  //
  //         for(int num = 0; num < 3 ; num++) {
  //
  //           final diff = CalculatorRepository.calculateDistance(landmarks[anglePoints[num]], landmarks[neighbourAnglePoints[num]]);
  //
  //           final double bodyDistance;
  //           if(landmarks[11].accuracy > landmarks[12].accuracy)
  //             bodyDistance = CalculatorRepository.calculateDistance(landmarks[11], landmarks[23]);
  //           else
  //             bodyDistance = CalculatorRepository.calculateDistance(landmarks[12], landmarks[24]);
  //
  //           final diffPercentage = (diff/bodyDistance) * 100;
  //           print("diffPercentage ${landmarks[anglePoints[num]].type} $diffPercentage");
  //
  //           if(diffPercentage > ExerciseConsts.purifyThreshold) {
  //             isDifferent = true;
  //             break;
  //           }
  //
  //         }
  //
  //         if(!isDifferent) {
  //           purifiedAngles[index] = Angle(index, betterAngle.value, accuracy: betterAngle.accuracy);
  //           purifiedAngles[prevIndex] = Angle(prevIndex, betterAngle.value, accuracy: betterAngle.accuracy);
  //         }
  //         else {
  //           purifiedAngles[index] = angles[index]!;
  //           purifiedAngles[prevIndex] = angles[prevIndex]!;
  //         }
  //       }
  //     }
  //
  //   });
  //
  //   return purifiedAngles;
  // }


  DirectionType calculateDirectionType(List<Landmark> landmarks, poseDirectionType) {
    if(poseDirectionType == DirectionType.none) return DirectionType.none;

    const linePoints = ExerciseConsts.directionLine;
    if (max(linePoints.first, linePoints.last) < landmarks.length) {
      final direction= CalculatorRepository.calculateDirection(linePoints, landmarks);
      final horizontal = CalculatorRepository.isDirectionHorizontal(direction);
      return (horizontal) ? DirectionType.horizontal : DirectionType.vertical;
    }
    else {
      return poseDirectionType;
    }
  }


  Map<int, AngleResult> processUserAngles(Map<int, Angle> userAngles, Activity pose, userDirection) {
    return pose.processUserAngles(userAngles, pose.directionType, userDirection);
  }


  static double calculatePoseAccuracyPercentage(Map<int, AngleResult> angleResults) {

    double poseAccuracy = 0;

    int len = angleResults.length;

    angleResults.forEach((angleIndex, angle) {
      if(!(angle.isError)) poseAccuracy+= angle.accuracyPercentage;
    });


    poseAccuracy = (len > 0) ? poseAccuracy/len : 0;

    return poseAccuracy;
  }

  int updateTimesPerformed(currentScore, exerciseCounter, type, inRecommended) {
    if(!inRecommended) return 0;

    else {
      if(type == ActivityType.yoga) {
        return exerciseCounter + 1;
      }
      else {
        return currentScore~/ExerciseConsts.fitnessScoreAddFactor;
      }
    }
  }

  // int updateTimesPerformed(int times, ActivityStatus old, ActivityStatus latest) {
  //   if(old == ActivityStatus.start && latest == ActivityStatus.end) {
  //     return times+1;
  //   }
  //   else {
  //     return times;
  //   }
  // }


  ActivityStatus updateStatus(Map<int, AngleResult> angleResults, Activity pose, ActivityStatus currentStatus) {

    if(pose.getType() == ActivityType.yoga) {
      final accuracy = calculatePoseAccuracyPercentage(angleResults);
      return accuracy < ExerciseConsts.accuracyThreshold ? ActivityStatus.poseFailed : ActivityStatus.poseSuccess;
    }

    else {
      bool outOfRange = false;
      bool inRange = false;
      bool inStart = false;
      bool inEnd = false;

      angleResults.forEach((key, value) {
        if(value.status == ActivityStatus.outOfRange) outOfRange = true;
        if(value.status == ActivityStatus.poseFailed) outOfRange = true;
        if(value.status == ActivityStatus.inRange) inRange = true;
        if(value.status == ActivityStatus.start) inStart = true;
        if(value.status == ActivityStatus.end) inEnd = true;
      });

      final ActivityStatus newStatus;
      if(outOfRange) newStatus= ActivityStatus.outOfRange;
      else if(inRange) newStatus= ActivityStatus.inRange;
      else if(inEnd && inStart) newStatus= ActivityStatus.inRange;
      else if(inEnd && !inStart) newStatus= ActivityStatus.end;
      else newStatus= ActivityStatus.start;


      if(currentStatus == ActivityStatus.start && newStatus == ActivityStatus.end) return ActivityStatus.end;

      else if(newStatus == ActivityStatus.start) return ActivityStatus.start;

      else if(newStatus == ActivityStatus.inRange && currentStatus == ActivityStatus.end) return ActivityStatus.inRange;

      else if(newStatus == ActivityStatus.inRange && currentStatus == ActivityStatus.start) return ActivityStatus.start;

      else return ActivityStatus.outOfRange;
    }
  }


  double calculateCurrentScore(Map<int, AngleResult> angleResults, Activity pose,
      DateTime frameStartTime, ActivityStatus status) {

    return pose.calculateScore(angleResults, frameStartTime, status);
  }

}


