// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:flutter/foundation.dart';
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


  Map<int, AngleResult> purifyResults(Activity pose, Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    return pose.purifyResults(angleResults, mirror, type);
  }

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


