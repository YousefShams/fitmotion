// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/model/correction_landmark.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../shared/constants/exercise_constants.dart';
import 'calculator_repository.dart';
import 'package:collection/collection.dart';

class DetectorRepository {

  List<double> lastFramesBodyWidthRatio = [];
  bool lastResult = true;

  InputImage prepareImageForModel(CameraImage cameraImage, sensorOrientation) {

    WriteBuffer? allBytes = WriteBuffer();
    for (final Plane plane in cameraImage.planes) {
      allBytes.putUint8List(plane.bytes);
    }

    final bytes = allBytes.done().buffer.asUint8List();

    final Size imageSize = Size(cameraImage.width.toDouble(), cameraImage.height.toDouble());

    final InputImageRotation? imageRotation = InputImageRotationValue
        .fromRawValue(sensorOrientation);

    final InputImageFormat? inputImageFormat = InputImageFormatValue
        .fromRawValue(cameraImage.format.raw);

    final planeData = List<InputImagePlaneMetadata>.from(
        cameraImage.planes.map((Plane plane) =>
            InputImagePlaneMetadata(
                bytesPerRow: plane.bytesPerRow,
                height: plane.height,
                width: plane.width)
        ).toList()
    );

    final inputImageData = InputImageData(
      size: imageSize,
      imageRotation: imageRotation!,
      inputImageFormat: inputImageFormat!,
      planeData: planeData,
    );

    planeData.clear();
    allBytes = null;

    return InputImage.fromBytes(bytes: bytes, inputImageData: inputImageData);
  }


  Future<List<Landmark>> extractLandmarks(PoseDetector detector, frameDimensions, preprocessedImage) async {
    List<Landmark> landmarks = [];
    final poses = await detector.processImage(preprocessedImage);

    for (Pose pose in poses) {
      pose.landmarks.forEach((_, landmark) {
        landmarks.add(
            Landmark(
              frameDimensions["width"] - landmark.x,
              landmark.y,
              landmark.z, landmark.type.name, landmark.type.index,
              landmark.likelihood*100
            )
        );
      });
      break;
    }
    //landmarks.forEach((l) { print("${l.type}: (${l.x}, ${l.y})"); });
    return landmarks.toList();
  }


  Map<int, Angle> calculateAnglesFromLandmarks(List<Landmark> landmarks) {

    Map<int, Angle> angles = {};

    //List<int> points  --> each 3 points to calculate angle from

    for (List<int> points in ExerciseConsts.points4AngleCalcs) {
      if (max(points.first, points.last) < landmarks.length) {

        angles[points[1]] = CalculatorRepository.calculateAngle(points, landmarks);
      }
    }

    return angles;
  }


  bool bodyOrientationMatch(bool isPoseSide, List<Landmark> landmarks) {

    if(landmarks.isEmpty) return true;

    final ratio = CalculatorRepository.calculateBodyOrientationRatio(landmarks)!;


    lastFramesBodyWidthRatio.add(ratio);

    if(lastFramesBodyWidthRatio.length >= 5) {

      lastFramesBodyWidthRatio.remove(lastFramesBodyWidthRatio.max);


      final ratioAverage = lastFramesBodyWidthRatio.fold(
          0.0, (prev, curr) => prev+curr) / lastFramesBodyWidthRatio.length;

      lastFramesBodyWidthRatio.clear();

      final bool isUserSide;
      print(ratioAverage);
      if(ratioAverage > 0.65){
        isUserSide = false;
      } else if(ratioAverage < 0.45) {
        isUserSide = true;
      } else {
        isUserSide = isPoseSide;
      }

      final result = isPoseSide == isUserSide;
      lastResult = result;
      return result;
    }
    else {
      return lastResult;
    }
  }


  bool areAllLandmarksInFrame(List<Landmark> landmarks) {
    if(landmarks.length < 33) return false;

    final isEssentialLandmarksInFrame = landmarks.sublist(0,27).where(
            (landmark) => landmark.accuracy > 70).length;
    final isBottomEdgesLandmarksInFrame = landmarks.sublist(27,landmarks.length)
        .where((landmark) => landmark.accuracy > 35).length;

    return isEssentialLandmarksInFrame+isBottomEdgesLandmarksInFrame == 33;
  }


  List<CorrectionLandmark> getCorrectedLandmarkForMostError(
      Map<int,int> anglesErrorTimes, List<Landmark> landmarks,
      Activity exercise, Map<int,Angle?> poseAngles, bool isDirectionCorrect) {

    List<CorrectionLandmark> correctedLandmarks = [];

    //1- Getting most wrong angle index
    final mostErrorIndex= CalculatorRepository.getHighestErrorIndex(
        anglesErrorTimes, ExerciseConsts.errorDurationForLandmarkCorrection);

    if(anglesErrorTimes[mostErrorIndex]!/1000 < exercise.errorDurationForSpeech
      || !isDirectionCorrect){
      return [];
    }

    final isYoga = exercise.calculator.getType() == ActivityType.yoga;
    final startNum = [11,12,23,24].contains(mostErrorIndex) ? 0 : -1;
    final partsLists = isYoga ? [List.generate(2, (i) =>
      [mostErrorIndex+((startNum+i)*2), mostErrorIndex+(2*((startNum+i)+1))])]
    : ExerciseConsts.partsForCorrection;

    for(var partsList in partsLists) {
      List<CorrectionLandmark> currentCorrections = [];
      for(var part in partsList) {

        //2- Getting most wrong body part
        final errorLandmark = (currentCorrections.isEmpty) ? landmarks[part[0]] :
        currentCorrections.first.landmark;
        final nextLandmark = landmarks[part[1]];

        //3- Getting body part length
        final partLength = sqrt(pow(landmarks[part[1]].x - landmarks[part[0]].x, 2)
            + pow(landmarks[part[1]].y - landmarks[part[0]].y, 2));


        //4- Getting the correct landmark
        if(poseAngles[errorLandmark.index] == null) continue;
        final p1p2Angle = poseAngles[errorLandmark.index]!.value;
        final p2 = errorLandmark;
        final p1Index = ExerciseConsts.points4AngleCalcs.firstWhere((e) => e[1]==p2.index).first;
        final p1 = landmarks[p1Index];

        final lineSlopeAngle = atan((p2.y - p1.y)/(p2.x - p1.x)) * 180/pi;


        bool isError = false;
        late Landmark result;


        //5- Correcting the line direction
        do {
          final lineSlopeAngleNorm = lineSlopeAngle + (isError ? 180 : 0);
          double angle = lineSlopeAngleNorm + p1p2Angle;
          final angleRadians = angle * pi / 180;
          double x3 = p2.x + (partLength * cos(angleRadians));
          double y3 = p2.y + (partLength * sin(angleRadians));
          result= Landmark(x3, y3, 0,nextLandmark.type,nextLandmark.index,100);
          final calcAngle= CalculatorRepository.calculateAngle([0,1,2],[p1,p2,result]);
          isError = CalculatorRepository.calculateAngleDifferences(calcAngle.value, p1p2Angle) > 25;
          if(!isError) break;
        } while(isError);

        currentCorrections.add(CorrectionLandmark(result, null));
      }
      correctedLandmarks.addAll(currentCorrections);
    }
    return correctedLandmarks;
  }

  double getCorrectRotationAngle(List<Landmark> landmarks,
      List<CorrectionLandmark> correctionLandmarks, double poseDirection,
      bool isUserInverted, ActivityType type) {

    final isRightPartError = correctionLandmarks.any((l) =>l.prevIndex==ExerciseConsts.rightHip);
    final isLeftPartError = correctionLandmarks.any((l) =>l.prevIndex==ExerciseConsts.leftHip);
    if(!isRightPartError || !isLeftPartError) return 0;

    final bodyPoints = isRightPartError ? ExerciseConsts.rightBodyPart : ExerciseConsts.leftBodyPart;
    final bodyLandmark1 = landmarks.firstWhere((l) => l.index==bodyPoints.first);
    final bodyLandmark2 = correctionLandmarks.firstWhere((l) => l.prevIndex==bodyPoints.last);
    final bodyDirection = CalculatorRepository.calculateDirectionWithHorizontal(
        bodyLandmark1, bodyLandmark2.landmark);
    //print(bodyDirection);
    final invertedPoseDir = CalculatorRepository.calculateDirectionMirror(poseDirection);
    final originalDirection = isUserInverted ? invertedPoseDir : poseDirection;
    //print(originalDirection);
    final rotationAngle = CalculatorRepository.calculateAngleDifferences(
        originalDirection, bodyDirection);
    final angle = isUserInverted ? CalculatorRepository
        .calculateInvertedAngleValue(rotationAngle) : rotationAngle;
    return angle;
  }



  // List<CorrectionLandmark> getCorrectRotatedLandmarks(List<Landmark> landmarks,
  //     List<CorrectionLandmark> correctionLandmarks, double poseDirection,
  //     bool isUserInverted, ActivityType type, Map<int,Angle?> poseAngles) {
  //
  //   return correctionLandmarks;
  //   if(type==ActivityType.yoga) return correctionLandmarks;
  //
  //   final isRightPartError = correctionLandmarks.any((l) =>l.prevIndex==ExerciseConsts.rightHip);
  //   final isLeftPartError = correctionLandmarks.any((l) =>l.prevIndex==ExerciseConsts.leftHip);
  //   // correctionLandmarks.forEach((element) { print(element.prevIndex); print(element.currentIndex); });
  //   // print("is body error : ${isRightPartError || isLeftPartError}");
  //   if(!isRightPartError && !isLeftPartError) return correctionLandmarks;
  //
  //   final correctedLandmarks = correctionLandmarks.map((e) => e.landmark).toList();
  //   final bodyPoints = isRightPartError ? ExerciseConsts.rightBodyPart : ExerciseConsts.leftBodyPart;
  //   final bodyLandmark1 = landmarks.firstWhere((l) => l.index==bodyPoints.first);
  //   final bodyLandmark2 = correctionLandmarks.firstWhere((l) => l.prevIndex==bodyPoints.last);
  //   final bodyDirection = CalculatorRepository.calculateDirectionWithHorizontal(
  //       bodyLandmark1, bodyLandmark2.landmark);
  //   //print(bodyDirection);
  //   final invertedPoseDir = CalculatorRepository.calculateDirectionMirror(poseDirection);
  //   final originalDirection = isUserInverted ? invertedPoseDir : poseDirection;
  //   //print(originalDirection);
  //   final rotationAngle = CalculatorRepository.calculateAngleDifferences(originalDirection, bodyDirection);
  //   final angle = isUserInverted ? CalculatorRepository.calculateInvertedAngleValue(rotationAngle) : rotationAngle;
  //
  //   final centerX = (landmarks[ExerciseConsts.rightHip].x + landmarks[ExerciseConsts.leftHip].x)/2;
  //   final centerY = (landmarks[ExerciseConsts.rightHip].y + landmarks[ExerciseConsts.leftHip].y)/2;
  //
  //   List<CorrectionLandmark> correctlyRotatedLandmarks = [];
  //
  //   for(var part in ExerciseConsts.bodyPartsToRotate) {
  //
  //     //if(part1CorrectedLandmarks.isEmpty || part2CorrectedLandmarks.isEmpty) break;
  //
  //     final landmark = correctedLandmarks.firstWhereOrNull((l) => l.index==part.last);
  //     if(landmark!=null) {
  //       double x2 = landmark.x;
  //       double y2 = landmark.y;
  //
  //
  //       final anglesRadians = 100*pi/180;
  //       final translatedX = x2 - centerX;
  //       final translatedY = y2 - centerY;
  //       final xPrime = translatedX * cos(anglesRadians) - translatedY * sin(anglesRadians);
  //       final yPrime = translatedX * sin(anglesRadians) + translatedY * cos(anglesRadians);
  //       final newX2 = xPrime + centerX;
  //       final newY2 = yPrime + centerY;
  //
  //       // Translate the shape back to its original position
  //       // rotatedShape = rotatedShape.map((point) =>
  //       //     Point(point.x + center.x, point.y + center.y)).toList();
  //
  //
  //       final newLandmark = landmark.copyWith(newX2, newY2);
  //       //final newLandmarks = rotatedPartLandmarks.isNotEmpty ? [newLandmark2]: [newLandmark1,newLandmark2];
  //       final prevIndex = ((part.last-part.first).abs() != 2) ? part.first : null;
  //       correctlyRotatedLandmarks.add(CorrectionLandmark(newLandmark, null));
  //     }
  //   }
  //   correctlyRotatedLandmarks.forEach((element) {print(element.toString()); });
  //   return correctlyRotatedLandmarks;
  // }


  bool detectIsUserSideInversed(List<Landmark> landmarks, bool? isPoseRight) {
    if(isPoseRight==null) return false;
    final leftHipCameraDistance = landmarks[ExerciseConsts.leftHip].z;
    final rightHipCameraDistance = landmarks[ExerciseConsts.rightHip].z;
    final isUserRight = rightHipCameraDistance <= leftHipCameraDistance;
    return isPoseRight != isUserRight;
  }

  bool? isUserCurrentSideRight(bool isUserInversed, bool? isPoseRight) {
    if(isPoseRight==null) return null;
    return (!isUserInversed && isPoseRight) || (isUserInversed && !isPoseRight);
  }

  Map<int,int> calculateReportErrors(Map<int, AngleResult> angleResults,
      Map<int, int> prevErrors, DateTime frameStart, {required bool isSpeech}) {

    Map<int,int> errors = prevErrors;
    final errorTimeMs = DateTime.now().difference(frameStart).inMilliseconds;

    angleResults.forEach((index, angleResult) {
      if(angleResult.isError && angleResult.accuracyPercentage != null) {
        errors[index] = errors[index]! + errorTimeMs;
      }
      else {
        if(isSpeech) errors[index] = 0;
      }
    });

    return errors;
  }

}