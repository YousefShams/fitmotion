import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/view/exercise_view/components/exercise_circle_landmark.dart';
import 'package:onboarding/view/exercise_view/components/exercise_line_landmark.dart';
import 'dart:math';
import 'dart:core';
//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class ExerciseRepository {

  static const leftHand1 = [11,13];
  static const leftHand2 = [13,15];

  static const rightHand1 = [12,14];
  static const rightHand2 = [14,16];

  static const leftLeg1 = [23,25];
  static const leftLeg2 = [25,27];

  static const rightLeg1 = [24,26];
  static const rightLeg2 = [26,28];

  static const hips = [23,24];

  static const shoulders = [11,12];
  static const leftPart = [11,23];
  static const rightPart = [12,24];

  final partsToDraw = [leftHand1,leftHand2,rightHand1,rightHand2,leftLeg1,leftLeg2,rightLeg1,rightLeg2,hips,shoulders,leftPart,rightPart];


  final anglePoints = [
    {"name": "lHand1", "index": 11  , "points": [23,11,13]},
    {"name": "lHand2", "index": 13  , "points": [11,13,15]},
    {"name": "rHand1", "index": 12  , "points": [24,12,14]},
    {"name": "rHand2", "index": 14  , "points": [12,14,16]},
    {"name": "lLeg1" , "index": 23 , "points": [11,23,25]},
    {"name": "lLeg2" , "index": 25 , "points": [23,25,27]},
    {"name": "rLeg1" , "index": 24 , "points": [12,24,26]},
    {"name": "rLeg2" , "index": 26 , "points": [24,26,28]},
  ];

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

  Map calculateAngles (List<Landmark> landmarks) {

    Map angles = {};
    int i = 0;

    for (Map points in anglePoints) {

      if(points["points"][2]  <= landmarks.length) {

        double x1 = landmarks[ points["points"][0] ].x;  double y1 = landmarks[ points["points"][0] ].y;
        double x2 = landmarks[ points["points"][1] ].x;  double y2 = landmarks[ points["points"][1] ].y;
        double x3 = landmarks[ points["points"][2] ].x;  double y3 = landmarks[ points["points"][2] ].y;

        double angle = ( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2) ) * 180 / pi;  //angle equation

        if(angle < 0.0) angle += 360;
        if(angle > 180.0) angle -= 180;

        angles[ points["points"][1] ]=  {
          "name"  : anglePoints[i]["name"],
          "index" : anglePoints[i]["index"],
          "value" : angle
        };
      }

      i++;
    }
    return angles;
  }

  List<Widget> generateLandmarkCircleWidgets(List<Landmark> landmarks, height, width, angles) {
    return List.generate(landmarks.length, (i) =>
        ExerciseCircleLandmark(
          landmark: landmarks[i],
          radius: 3,
          sWidth: width,
          sHeight: height,
          content: angles[i] != null ?  angles[i]["value"].round() : landmarks[i].index ,
        )
    );
  }

  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks, height, width, {lHand1Err=false, lHand2Err=false, rHand1Err=false, rHand2Err=false, lLeg1Err=false, lLeg2Err=false, rLeg1Err=false, rLeg2Err=false}) {

    List<Widget> lines = [];
    List<bool> errors = [lHand1Err,lHand2Err, rHand1Err, rHand2Err, lLeg1Err, lLeg2Err, rLeg1Err, rLeg2Err, false, false,false,false];

    int i = 0;

     for(List part in partsToDraw) {
       if(part[1] > landmarks.length-1) continue;
       lines.add(
           ExerciseLineLandmark(
               width: width,
               height: height,
               x1: landmarks[part[0]].x,
               x2: landmarks[part[1]].x,
               y1: landmarks[part[0]].y,
               y2: landmarks[part[1]].y,
               color: errors[i] ? Colors.redAccent : Colors.cyanAccent,
           )
       );
       i++;
     }


    return lines.toList();

  }
}


