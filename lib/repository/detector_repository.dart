// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/angle_model.dart';
import '../model/landmark_model.dart';
import '../shared/constants/exercise_constants.dart';
import 'exercise_repository.dart';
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


  double _manhattanDistance(Landmark point1, Landmark point2) {
    double distanceX = (point2.x - point1.x).abs();
    double distanceY = (point2.y - point1.y).abs();
    double distance = (distanceX + distanceY) / 2;
    return distance;
  }
}