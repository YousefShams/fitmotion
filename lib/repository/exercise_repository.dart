import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/view/exercise_view/components/exercise_circle_landmark.dart';
import 'package:onboarding/view/exercise_view/components/exercise_line_landmark.dart';
import 'dart:math';
import 'dart:core';
//Repositories are only made for clean code purposes
//Here we have the functions that we use in the exercise screen

class ExerciseRepository {



  //LINES TO DRAW

  //the output list of landmarks from a photo contains 33 element
  //each element represents point (landmark) on the body that have x and y

  //each of the following variables contains two indices, that will be used
  //to access the list of landmarks, each index will access a a landmark from a list
  //but here we want to access two points at a time, these 2 point will have x and y,
  //the x,y of the 2 points will be used to draw line between the 2 point in the ui

  static const leftHand1 = [11,13]; //part in left hand, from shoulder to elbow
  static const leftHand2 = [13,15]; //part in left hand, from elbow to wrist

  static const rightHand1 = [12,14]; //part in right hand, from shoulder to elbow
  static const rightHand2 = [14,16]; //part in right hand, from elbow to wrist

  static const leftLeg1 = [23,25];  //part in left leg, from hip to knee
  static const leftLeg2 = [25,27];  //part in left leg, from knee to ankle

  static const rightLeg1 = [24,26]; //part in right leg, from hip to knee
  static const rightLeg2 = [26,28]; //part in right leg, from knee to ankle

  static const hips = [23,24];   //hip part

  static const shoulders = [11,12];  //shoulder part
  static const leftPart = [11,23];  //part from left shoulder to the left hip
  static const rightPart = [12,24]; //part from right shoulder to the right hip


  final partsToDraw = [leftHand1,leftHand2,rightHand1,rightHand2,leftLeg1,leftLeg2,rightLeg1,rightLeg2,hips,shoulders,leftPart,rightPart];

  static const accuracyThreshold = 87;  //accuracy of angles should be more than 90%

  //the angle is calculated on 3 points, for example if we want to calculate
  //the angle of the elbow of the hand, then we need 3 points which are
  //shoulder point, elbow point and the wrist point
  // the name and index are additional info, and they are like id to the points calculated

  final List<Map> anglePoints = [
    {"name": "lHand1", "index": 11  , "points": [23,11,13]},
    {"name": "lHand2", "index": 13  , "points": [11,13,15]},
    {"name": "rHand1", "index": 12  , "points": [24,12,14]},
    {"name": "rHand2", "index": 14  , "points": [12,14,16]},
    {"name": "lLeg1" , "index": 23 , "points": [11,23,25]},
    {"name": "lLeg2" , "index": 25 , "points": [23,25,27]},
    {"name": "rLeg1" , "index": 24 , "points": [12,24,26]},
    {"name": "rLeg2" , "index": 26 , "points": [24,26,28]},
  ];

  final Map angleThresholds = {
    11: accuracyThreshold,
    13: accuracyThreshold,
    12: accuracyThreshold,
    14: accuracyThreshold,
    23: 70.0 ,
    25: accuracyThreshold ,
    24: 70.0 ,
    26: accuracyThreshold ,
  };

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


  Map<int,Angle> getPoseAngles({
    required lShoulder, required rShoulder, required lElbow, required rElbow,
    required lWaist, required rWaist, required lKnee, required rKnee
  }) {
    return {
      11: Angle("lHand1", 11, lShoulder) ,
      13: Angle("lHand2", 13, lElbow),
      12: Angle("rHand1", 12, rShoulder),
      14: Angle("rHand2", 14, rElbow)  ,
      23: Angle("lLeg1", 23,  lWaist) ,
      25: Angle("lLeg2", 25,  lKnee) ,
      24: Angle("rLeg1", 24,  rWaist) ,
      26: Angle("rLeg2", 26,  rKnee) ,
    };
  }

  Map<int,Angle> calculateAngles (List<Landmark> landmarks) {

    Map<int,Angle> angles = {};

    int i = 0;
    for (Map points in anglePoints) {
      if(points["points"][2]  <= landmarks.length) {

        double x1 = landmarks[ points["points"][0] ].x;  double y1 = landmarks[ points["points"][0] ].y;
        double x2 = landmarks[ points["points"][1] ].x;  double y2 = landmarks[ points["points"][1] ].y;
        double x3 = landmarks[ points["points"][2] ].x;  double y3 = landmarks[ points["points"][2] ].y;
        double angle = (atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi;  //angle equation

        if(angle < 0)   angle += 360.0;
        if(points["name"].startsWith("r"))    angle = 360.0 - angle;

        //Google's way to compute angles
        //double angle = (( atan2(y3 - y2, x3 - x2) - atan2(y1 - y2, x1 - x2)) * 180 / pi).abs();
        //if(angle > 180.0) angle = 360 - angle;

        angles[ points["index"] ]=  Angle(anglePoints[i]["name"], anglePoints[i]["index"], angle);
      }

      i++;
    }

    return angles;
  }


  Map<String,AngleResult> processAngles(Map<int,Angle> userAngles, Map<int,Angle>poseAngles) {
    Map<String,AngleResult> anglesResults = {};
    if(userAngles.length == poseAngles.length) {

      poseAngles.forEach((index, poseAngle) {
        double error = (poseAngle.value - userAngles[index]!.value).abs();
        double maxError = 180;

        double errorPercentage = error * 100.0 / maxError;
        double accuracyPercentage = 100.0 - errorPercentage;
        bool isError = accuracyPercentage < accuracyThreshold ;

        anglesResults[poseAngle.name] = AngleResult(poseAngle.name, accuracyPercentage, isError);
      });
    }
    return anglesResults;
  }


  List<Widget> generateLandmarkCircleWidgets(List<Landmark> landmarks, height, width, Map<int,Angle> angles) {

    return List.generate(landmarks.length, (i) =>
        ExerciseCircleLandmark(
          landmark: landmarks[i], radius: 10, sWidth: width, sHeight: height,
          content: angles[i]?.value.round() ?? " ",
        )
    );

  }


  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks, height, width, Map<String,AngleResult>res) {

    List<Widget> lines = [];
    List<bool> errors;
    bool isNoErrors = false;

    if(res.isNotEmpty) {
      errors = [ res["lHand1"]!.isError,res["lHand2"]!.isError, res["rHand1"]!.isError,
        res["rHand2"]!.isError, res["lLeg1"]!.isError, res["lLeg2"]!.isError,
        res["rLeg1"]!.isError, res["rLeg2"]!.isError, false, false,false,false];
      isNoErrors = !(errors.contains(true));
    }
    else {
      errors = List.generate(partsToDraw.length, (index) => true);
    }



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
             color: (isNoErrors) ? AppStyles.primaryColor : errors[i] ? Colors.redAccent : Colors.cyanAccent,
           )
       );
       i++;
     }


    return lines.toList();

  }
}


