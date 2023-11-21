// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/correction_landmark.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../shared/constants/exercise_constants.dart';
import 'calculator_repository.dart';
import 'package:collection/collection.dart';

class DetectorRepository {

  List<double> lastFramesBodyWidthRatio = [];
  bool lastResult = false;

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
              frameDimensions["width"] -landmark.x ,
              landmark.y,
              landmark.z, landmark.type.name, landmark.type.index,
              landmark.likelihood*100
            )
        );
      });
      break;
    }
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

    double bodyHeight1 = _manhattanDistance(landmarks[11], landmarks[23]);
    double bodyHeight2 = _manhattanDistance(landmarks[12], landmarks[24]);
    double bodyHeight = min(bodyHeight1, bodyHeight2);
    double bodyWidth = _manhattanDistance(landmarks[23],landmarks[24]);
    final ratio = (bodyWidth*2) / bodyHeight;


    lastFramesBodyWidthRatio.add(ratio);

    if(lastFramesBodyWidthRatio.length >= 5) {

      lastFramesBodyWidthRatio.remove(lastFramesBodyWidthRatio.max);
      lastFramesBodyWidthRatio.remove(lastFramesBodyWidthRatio.max);


      final ratioAverage = lastFramesBodyWidthRatio.fold(
          0.0, (prev, curr) => prev+curr) / lastFramesBodyWidthRatio.length;

      lastFramesBodyWidthRatio.clear();

      final bool isUserSide;
      if(ratioAverage > 0.65){
        isUserSide = false;

      } else if(ratioAverage < 0.5) {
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
      Map<int,int> anglesErrorTimes, List<Landmark> landmarks, Activity exercise,
      Map<int,Angle?> poseAngles, bool isSameInvertedAngles) {

    List<CorrectionLandmark> correctedLandmarks = [];

    //1- Getting most wrong angle index
    final mostErrorIndex= CalculatorRepository.getHighestErrorIndex(
        anglesErrorTimes, ExerciseConsts.errorDurationForLandmarkCorrection);

    if(anglesErrorTimes[mostErrorIndex]!/1000 < ExerciseConsts.
    errorDurationForLandmarkCorrection || isSameInvertedAngles) return [];


    final startNum = [11,12,23,24].contains(mostErrorIndex) ? 0 : -1;


    for(int i = startNum; i < startNum+2; i++) {

      //2- Getting most wrong body part
      final part = [mostErrorIndex+(i*2), mostErrorIndex+(2*(i+1))];
      final errorLandmark = (correctedLandmarks.isEmpty) ? landmarks[part[0]] :
      correctedLandmarks.first.landmark;
      final nextLandmark = landmarks[part[1]];

      //3- Getting body part length
      final partLength = sqrt(pow(landmarks[part[1]].x - landmarks[part[0]].x, 2)
          + pow(landmarks[part[1]].y - landmarks[part[0]].y, 2));


      //4- Getting the correct landmark
      final p1p2Angle = poseAngles[errorLandmark.index]!.value;
      final p2 = errorLandmark;
      final p1Index = ExerciseConsts.points4AngleCalcs.firstWhere((e) => e[1]==p2.index).first;
      final p1 = landmarks[p1Index];

      final lineSlopeAngle = atan((p2.y - p1.y)/(p2.x - p1.x)) * 180/pi;

      // final isLeft = ExerciseConsts.angelNames[errorLandmark.index]!.toLowerCase().contains("left");
      //
      // final isError = (!isLeft && p1p2Angle>=180 && lineSlopeAngle.isNegative)
      //  || (!isLeft && p1p2Angle<180 && !lineSlopeAngle.isNegative)
      //  || (isLeft && p1p2Angle<180 && lineSlopeAngle.isNegative)
      //  || (isLeft && p1p2Angle>=180 && !lineSlopeAngle.isNegative);
      //
      // final lineSlopeAngleNorm = lineSlopeAngle + (isError ? 180 : 0);
      // double angle = lineSlopeAngleNorm - p1p2Angle;
      // print(lineSlopeAngle);
      // //print(lineSlopeAngleNorm);
      // print(angle);
      // print(p1p2Angle);

      bool isError = false;
      late Landmark result;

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

      correctedLandmarks.add(CorrectionLandmark(result));
    }
    return correctedLandmarks;
  }

  bool detectIsUserSideInversed(List<Landmark> landmarks, bool? isPoseRight) {
    if(isPoseRight==null) return false;
    final leftHipCameraDistance = landmarks[ExerciseConsts.leftHip].z;
    final rightHipCameraDistance = landmarks[ExerciseConsts.rightHip].z;
    final isUserRight = rightHipCameraDistance <= leftHipCameraDistance;
    return isPoseRight != isUserRight;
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


  double _manhattanDistance(Landmark point1, Landmark point2) {
    double distanceX = (point2.x - point1.x).abs();
    double distanceY = (point2.y - point1.y).abs();
    double distance = (distanceX + distanceY) / 2;
    return distance;
  }
}