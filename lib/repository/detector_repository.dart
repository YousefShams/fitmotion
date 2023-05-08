// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/angle_model.dart';
import '../model/landmark_model.dart';
import '../shared/constants/exercise_constants.dart';
import 'exercise_repository.dart';


class DetectorRepository {

  InputImage prepareImageForModel(cameraImage, sensorOrientation) {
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
              landmark.x / frameDimensions["height"],
              landmark.y / frameDimensions["width"],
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


  bool bodyOrientationMatch(bool side, List<Landmark> landmarks) {

    if(landmarks.isEmpty) return true;
    final halfBody1 = Landmark((landmarks[11].x+landmarks[23].x)/2, (landmarks[11].y+landmarks[23].y)/2, 0.0, "", 0, 0);
    final halfBody2 = Landmark((landmarks[12].x+landmarks[24].x)/2, (landmarks[12].y+landmarks[24].y)/2, 0.0, "", 0, 0);

    double bodyHeight = _manhattanDistance(landmarks[11], landmarks[23]);
    double bodyWidth = _manhattanDistance(halfBody1, halfBody2);

    //print("body width: ${bodyWidth}");
    double ratio = bodyHeight/bodyWidth;
    //print(ratio);
    double threshold = 2;
    final bool isUserSide;

    if (ratio >= threshold) isUserSide = true;

    else isUserSide = false;

    return side == isUserSide;
  }

  double _manhattanDistance(Landmark point1, Landmark point2) {
    double distanceX = (point2.x - point1.x).abs();
    double distanceY = (point2.y - point1.y).abs();
    double distance = (distanceX + distanceY) / 2;
    return distance;
  }

}