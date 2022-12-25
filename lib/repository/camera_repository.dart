import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

//Repositories are only made for a clean code purposes
//Here we have the functions that we use in the exercise screen

class CameraRepository {

  InputImage prepareImageForModel(cameraImage, sensorOrientation) {

    WriteBuffer? allBytes = WriteBuffer();
    for (final Plane plane in cameraImage.planes) {
      allBytes?.putUint8List(plane.bytes);
    }
    final bytes = allBytes?.done().buffer.asUint8List();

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

    return InputImage.fromBytes(bytes: bytes!, inputImageData: inputImageData);
  }

  Future<List<Map>> extractLandmarks(detector, inputImage) async {

    List<Map> landmarks = [];
    for (Pose pose in (await detector.processImage(inputImage))) {

      pose.landmarks.forEach((_, landmark) {
        landmarks.add({"x": landmark.x, "y": landmark.y, "type": landmark.type.name});
        //debugPrint("type: $type,   x :${x.round()},   y:${y.round()},  score: ${landmark.likelihood.toStringAsPrecision(4)}\n");
      });
    }
    return landmarks.toList();
  }

  List<Widget> generateUILandmarks(List<Map> landmarks) {
    return List.generate(landmarks.length, (i) =>
        Positioned(
          top: landmarks[i]["y"]+ 80,
          right: landmarks[i]["x"] -60 ,
          child:  Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppStyles.primaryColorDarker,),
          ),
        )
    );
  }

}