// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:collection/collection.dart';
import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/model/angle_result_model.dart';
import 'package:fitmotion/model/correction_text.dart';
import 'package:fitmotion/model/landmark_model.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/correction_range_enum.dart';
import 'dart:math';
import 'dart:core';
import '../model/angle_model.dart';
import '../shared/constants/general_constants.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import '../shared/enums/correction_direction_enum.dart';
import '../shared/enums/correction_type_enum.dart';



class CalculatorRepository {


  static Angle calculateAngle(List<int> points, List<Landmark> landmarks) {

    double x1 = landmarks[ points[0] ].x;  double y1 = landmarks[ points[0] ].y;
    double x2 = landmarks[ points[1] ].x;  double y2 = landmarks[ points[1] ].y;
    double x3 = landmarks[ points[2] ].x;  double y3 = landmarks[ points[2] ].y;


    double angle = ( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2) )* 180/pi;

    if(angle < 0) angle += 360;

    //print("Angle ${landmarks[points[1]].type}: $angle");

    double accuracy = min(landmarks[ points[0] ].accuracy,
        min(landmarks[ points[1] ].accuracy,landmarks[ points[2] ].accuracy));

    //print("Angle pred accuracy ${landmarks[points[1]].type}: $accuracy");

    return Angle(points[1], angle, predAccuracy: accuracy);
  }

  static AngleResult calculatePoseAngleResult(Angle userAngle, Angle? poseAngle,
      Map thresholds) {

    if(poseAngle == null)
      return AngleResult(userAngle.name, 100, false, ActivityStatus.none, null);

    if(userAngle.predAccuracy < 25)
      return AngleResult(userAngle.name,null,true,ActivityStatus.poseFailed,null);

    final difference = calculateAngleDifferences(poseAngle.value, userAngle.value);

    final accuracy = calculatePoseAccuracy(difference, poseAngle.index, thresholds);

    //print("${userAngle.name} pose acc: $accuracy%");
    final isError = calculateError(accuracy, poseAngle.index);

    final correctionType = calculateCorrectionType(isError, userAngle.value, poseAngle.value);

    final correctionDir = calculateCorrectionDirection(isError, userAngle.value, poseAngle.value);

    final status = isError ? ActivityStatus.poseFailed : ActivityStatus.poseSuccess;

    final correctionString = calculateCorrectionString(isError ,correctionType, correctionDir, poseAngle);

    return AngleResult(poseAngle.name, accuracy, isError, status, correctionString);
  }

  static double? calculateAccuracyPercentage(Map<int, AngleResult> angleResults) {

    double poseAccuracyTotal = 0;
    bool foundAccuracy = false;
    bool foundError = false;
    int accuraciesLength = angleResults.length;

    angleResults.forEach((angleIndex, angle) {

      if(!angle.isError) {
        if(angle.accuracyPercentage != null) {
          foundAccuracy = true;
          poseAccuracyTotal += angle.accuracyPercentage!;
        }
        else accuraciesLength -= 1;
      }
      else {
        foundError = true;
      }
    });

    if(accuraciesLength <= 0 && !foundAccuracy) return null;
    final poseAccuracyPercentage = poseAccuracyTotal/accuraciesLength;
    final successPercentage = (!foundError && foundAccuracy) ? 100 : 0;
    final accuracyPercentage = (poseAccuracyPercentage*0.7)+(successPercentage*0.3);
    return accuracyPercentage;
  }

  static List<double> calculateAccuracyList(Map<int, AngleResult> angleResults,
    double currentScore, ActivityType type, int poseLength,
    List<double> prevAccuracies) {

    if(type==ActivityType.yoga) {
     final accuracy = calculateAccuracyPercentage(angleResults);
     return (accuracy!=null) ? [...prevAccuracies, accuracy ] : prevAccuracies.toList();
    }

    else {
      return [currentScore/ExerciseConsts.fitnessScoreAddFactor/poseLength*100];
    }
  }

  static double calculateDirectionMirror(double direction) {
    final diff = 180 - direction;
    return (diff.isNegative) ? 360-diff : diff;
  }

  static double calculateAngleDifferences(double first, double second) {
    double phi = ((first-second) % 360).abs();
    double error = phi > 180 ? 360 - phi : phi;
    return error;
  }

  static double calculatePoseAccuracy(double error, int angleIndex, Map thresholds) {
    double maxError = 180;
    double errorPercentage = error*ExerciseConsts.yogaAngleThresholds[angleIndex]/maxError;
    double accuracyPercentage = (100.0 - errorPercentage);
    return accuracyPercentage;
  }

  static bool calculateError(double accuracy, int angleIndex) {
    return accuracy < ExerciseConsts.yogaAngleThresholds[angleIndex];
  }

  static Map<int, Angle?> calculateInvertedAngles(Map<int, Angle?> poseAngles) {

    Map<int,Angle?> result = {};
    poseAngles.forEach((index, angle) {
      if(angle != null) {
        double angleInverted = (angle.value - 360).abs();
        result[index] = Angle(index, angleInverted);
      } else {
        result[index] = null;
      }
    });

    return result;
  }

  static Map<int, Angle?> calculateBodyInvertedAngles(Map<int, Angle?> poseAngles) {

    Map<int,Angle?> result = {};
    poseAngles.forEach((index, angle) {
      if(angle != null) {
        if(angle.index % 2 == 0) {
          final temp = angle.copyWith();
          final prevAngle = poseAngles[index-1];
          final angle1 = angle.copyWith(newValue: prevAngle?.value, newPredAcc: prevAngle?.predAccuracy);
          final angle2 = prevAngle?.copyWith(newValue: temp.value, newPredAcc: temp.predAccuracy);
          result[angle1.index] = angle1;
          if(angle2!=null) result[angle2.index] = angle2;
        }
      } else {
        result[index] = null;
      }
    });

    return result;
  }

  static Angle calculateInvertedAngle(Angle poseAngle) {
    final value = calculateInvertedAngleValue(poseAngle.value);
    return Angle(poseAngle.index,value);
  }

  static double calculateInvertedAngleValue(double angle) {
    return (angle - 360).abs();
  }

  static List<int> getAnglePoints(Angle angle) {
    for(List<int> points in ExerciseConsts.points4AngleCalcs) {
      if(angle.index == points[1]) {
        return points;
      }
    }
    throw Exception("This angle index is not found in exercise constants");
  }

  static double calculateDistanceBetweenTwoLandmarks(Landmark first, Landmark second) {
    double q1 = pow((second.y - first.y), 2).toDouble();
    double q2 = pow((second.x - first.x), 2).toDouble();
    return sqrt(q1+q2);
  }

  static CorrectionType calculateCorrectionType(bool isError, double userAngle, double poseAngle) {
    if(!isError) return CorrectionType.none;

    else {
      final poseAngleDiffFrom180 = calculateAngleDifferences(poseAngle, 180);
      final userAngleDiffFrom180 = calculateAngleDifferences(userAngle, 180);

      return poseAngleDiffFrom180 < userAngleDiffFrom180
          ? CorrectionType.widen: CorrectionType.tighten;
    }

  }

  static CorrectionDirection calculateCorrectionDirection(bool isError, double userAngle, double poseAngle) {
    if(!isError) return CorrectionDirection.none;

    else {

      if(min(calculateAngleDifferences(userAngle, 180), calculateAngleDifferences(userAngle, 0)) <= 20) {
        return CorrectionDirection.sameDirection;
      }

      if(userAngle > 180 && poseAngle < 180 || userAngle < 180 && poseAngle > 180) {
        return CorrectionDirection.otherDirection;
      }
      else {
        return CorrectionDirection.sameDirection;
      }
    }

  }


  static CorrectionText? calculateCorrectionString(bool isError,
      CorrectionType correctionType, CorrectionDirection correctionDir, Angle poseAngle) {

    if(!isError) return null;

    final angle180Diff = calculateAngleDifferences(poseAngle.value, 180);
    //==CorrectionType.widen ? "widen" : "tighten";
    //==CorrectionDirection.sameDirection ? "" : "at the opposite direction";
    final CorrectionRange wideningRange;

    if(angle180Diff >= 0 && angle180Diff< 10) wideningRange = CorrectionRange.fullyWide;//"is fully wide or straight";
    else if (angle180Diff >= 10 && angle180Diff< 30) wideningRange = CorrectionRange.closeFullWide;//"is close to be fully wide";
    else if (angle180Diff >= 30 && angle180Diff< 60) wideningRange = CorrectionRange.partiallyWide;//"is partially wide";
    else if (angle180Diff >= 60 && angle180Diff< 85) wideningRange = CorrectionRange.closeNinety;//"is close to 90 degrees";
    else if (angle180Diff >= 85 && angle180Diff< 95) wideningRange = CorrectionRange.ninetyDegrees;//"is exactly 90 degrees";
    else if (angle180Diff >= 95 && angle180Diff< 120) wideningRange = CorrectionRange.closeNinety;//"is close to 90 degrees";
    else if (angle180Diff >= 120 && angle180Diff< 150) wideningRange = CorrectionRange.partiallyTight;//"is partially tight";
    else if (angle180Diff >= 150 && angle180Diff< 170) wideningRange = CorrectionRange.closeFullTight;//"is close to be fully tight";
    else wideningRange = CorrectionRange.fullyTight;//"is fully tight or closed";

    return CorrectionText(true, correctionType, wideningRange, correctionDir, null);
  }

  static Map<int,bool> checkIfSideMirrored(Map<int, Angle?> poseAngles, bool side) {

    Map<int,bool> isMirror = ExerciseConsts.angelNames.keys.toList().asMap().map
      ((i,k) => MapEntry(k, false));

    if(!side) {
      return isMirror;
    }

    else {
      poseAngles.forEach((index, angle) {
        if(index % 2 == 0) {

          final diff = (angle==null || poseAngles[index-1]==null) ? 0 :
          calculateAngleDifferences(poseAngles[index]!.value, poseAngles[index-1]!.value);

          if(diff < 15) {
            isMirror[index] = true;
            isMirror[index-1] = true;
          }
        }
      });
    }
    return isMirror;
  }

  dynamic calculateExerciseEstimatedTime(List<Activity> previousPoses) {
    int totalSeconds = 0;
    for (var pose in previousPoses) { totalSeconds += pose.time; }
    return totalSeconds;
  }


  static double calculateDirectionWithHorizontal(Landmark first, Landmark second) {
    //Direction calculation
    final xDifference = second.x - first.x;
    final yDifference = second.y - first.y;
    double direction = (atan2(yDifference, xDifference)) * 180.0/pi;
    if(direction.isNegative) direction = 360 + direction;
    //print("direction: $direction");
    return direction;
  }

  bool calculateCorrectDirection(List<Landmark> landmarks,
      List<double>? directionVal, bool isUserInversed, double poseDirection) {

    const linePoints = ExerciseConsts.directionLine;
    if (max(linePoints.first, linePoints.last) < landmarks.length && directionVal!=null) {

      const bodyPoints = ExerciseConsts.rightBodyPart;
      final bodyDirection = CalculatorRepository.calculateDirectionWithHorizontal(
          landmarks[bodyPoints.first], landmarks[bodyPoints.last]);

      //print("Body direction : $bodyDirection");

      final invertedPoseDir = CalculatorRepository.calculateDirectionMirror(poseDirection);
      final originalDirection = isUserInversed ? invertedPoseDir : poseDirection;

      final rotationAngle = CalculatorRepository.calculateAngleDifferences(
          originalDirection, bodyDirection);
      final angle = isUserInversed ? CalculatorRepository
          .calculateInvertedAngleValue(rotationAngle) : rotationAngle;
      final normAngle = angle > 180 ? 360-angle : angle;
      return normAngle < ExerciseConsts.allowedBodyDirectionDistance;
    }
    else {
      return true;
    }
  }

  static bool? isDirectionHorizontal(double direction) {
    const factor = 32.5;
    final normDirection = (direction>180) ? 360-direction : direction;
    final diff = calculateAngleDifferences(normDirection, 180);

    if(diff<=factor || diff>= 180-factor) {
      return true;
    }
    else if((diff > factor && diff < 90-factor)||(diff > factor+90 && diff < 180-factor)) {
      return null;
    }
    else {
      return false;
    }
  }

  int updateTimesPerformed(currentScore, exerciseCounter, type, inExerciseList) {
    if(!inExerciseList) return 0;

    else {
      if(type == ActivityType.yoga) {
        return exerciseCounter + 1;
      }
      else {
        return currentScore~/ExerciseConsts.fitnessScoreAddFactor;
      }
    }
  }

  static int getHighestErrorIndex(Map<int,int> reportErrors, double errorDurationForSpeech) {
    //error.value is error seconds , error.key is angle index
    final errors = reportErrors.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    for(var error in errors) {
      if(!ExerciseConsts.hips.contains(error.key)) {
        if(error.value >= errorDurationForSpeech) return error.key;
      }
    }
    return errors.first.key;
  }

  static double? calculateBodyOrientationRatio(List<Landmark> landmarks) {
    if(landmarks.isEmpty) return null;
    double bodyHeight1 = CalculatorRepository.calculateManhattanDistance(landmarks[11], landmarks[23]);
    double bodyHeight2 = CalculatorRepository.calculateManhattanDistance(landmarks[12], landmarks[24]);
    double bodyHeight = min(bodyHeight1, bodyHeight2);
    double bodyWidth = CalculatorRepository.calculateManhattanDistance(landmarks[23],landmarks[24]);
    final ratio = (bodyWidth*2) / bodyHeight;
    return ratio;
  }

  static double calculateManhattanDistance(Landmark point1, Landmark point2) {
    double distanceX = (point2.x - point1.x).abs();
    double distanceY = (point2.y - point1.y).abs();
    double distance = (distanceX + distanceY) / 2;
    return distance;
  }

  bool isSuccessfulExercise(List<double> accuracies, int currentCounter,
      int counterLength, ActivityType type) {
    bool success = false;
    if(type == ActivityType.yoga) {
      final accuracy = accuracies.isNotEmpty ? accuracies.average : 0;
      success = accuracy >= GeneralConstants.celebrationAccuracy;
    }
    else {
      success = currentCounter >= counterLength;
    }
    return success;
  }
}


