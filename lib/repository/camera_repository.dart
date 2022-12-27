import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/view/exercise_view/components/exercise_circle_landmark.dart';
import 'package:onboarding/view/exercise_view/components/exercise_line_landmark.dart';

//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class CameraRepository {

  static const leftHand = [[11,13],[13,15]];
  static const rightHand = [[12,14], [14,16]];
  static const leftLeg = [[23,25],[25,27]];
  static const rightLeg = [[24,26],[26,28]];
  static const hips = [[23,24]];

  static const shoulders = [[11,12]];
  static const leftPart = [[11,23]];
  static const rightPart = [[12,24]];

  final allParts = [leftHand,rightHand,leftLeg,rightLeg,hips,shoulders,leftPart,rightPart];


  InputImage prepareImageForModel(cameraImage, sensorOrientation) {

    WriteBuffer? allBytes = WriteBuffer();
    for (final Plane plane in cameraImage.planes) {
      allBytes.putUint8List(plane.bytes);
    }
    final bytes = allBytes.done().buffer.asUint8List();

    final Size imageSize = Size(cameraImage.width.toDouble(), cameraImage.height.toDouble());

    final InputImageRotation? imageRotation =
    InputImageRotationValue.fromRawValue(sensorOrientation);

    final InputImageFormat? inputImageFormat = InputImageFormatValue.fromRawValue(cameraImage.format.raw);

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

  Future<List<Landmark>> extractLandmarks(detector, frameDimensions, inputImage) async {

    List<Landmark> landmarks = [];

    for (Pose pose in (await detector.processImage(inputImage)) ) {

      pose.landmarks.forEach((_, landmark) {
        landmarks.add(
            Landmark(
              landmark.x / frameDimensions["width"],
              landmark.y / frameDimensions["height"],
              landmark.type.name,
              landmark.type.index
            )
        );

      });
      break;
    }
    return landmarks.toList();
  }

  List<Widget> generateLandmarkCircleWidgets(List<Landmark> landmarks, height, width) {
    return List.generate(landmarks.length, (i) =>
        ExerciseCircleLandmark(
          landmark: landmarks[i],
          radius: 5,
          sWidth: width,
          sHeight: height,
        )
    );
  }

  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks, height, width,
      {lHandErr=false, rHandErr=false, lLegErr=false, rLegErr=false, hipsErr= false}) {

    List<Widget> lines = [];
    List<bool> errors = [lHandErr, rHandErr, lLegErr, rLegErr, hipsErr, false,false,false];
    int i = 0;

    for (List bones in allParts) {
      for(List bone in bones) {
        if(bone[1] > landmarks.length-1) continue;
        lines.add(
            ExerciseLineLandmark(
                width: width,
                height: height,
                x1: landmarks[bone[0]].x,
                x2: landmarks[bone[1]].x,
                y1: landmarks[bone[0]].y,
                y2: landmarks[bone[1]].y,
                color: errors[i] ? Colors.redAccent : Colors.cyanAccent,
            )
        );
      }
      i++;
    }

    return lines.toList();

  }
}


