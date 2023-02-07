import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../model/landmark_model.dart';

class DetectorRepository {

  InputImage prepareImageForModel(cameraImage, sensorOrientation) {
    WriteBuffer? allBytes = WriteBuffer();
    for (final Plane plane in cameraImage.planes) {
      allBytes.putUint8List(plane.bytes);
    }

    final bytes = allBytes
        .done()
        .buffer
        .asUint8List();

    final Size imageSize = Size(
        cameraImage.width.toDouble(), cameraImage.height.toDouble());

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
                landmark.z, landmark.type.name, landmark.type.index
            )
        );
      });
      break;
    }
    return landmarks.toList();
  }

  // Future<List<Landmark>> extractActualPoseLandmarks(PoseDetector detector, frameDimensions, Activity pose) async {
  //   List<Landmark> landmarks = [];
  //
  //   Directory directory = await getApplicationDocumentsDirectory();
  //   var dbPath = join(directory.path, pose.name);
  //   ByteData data = await rootBundle.load(pose.imageUrl);
  //   List<int> bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  //   final file = await File(dbPath).writeAsBytes(bytes);
  //
  //   final image = InputImage.fromFile(file);
  //   final poses = await detector.processImage(image);
  //
  //   for (Pose pose in poses) {
  //     pose.landmarks.forEach((_, landmark) {
  //       landmarks.add(
  //           Landmark(
  //               landmark.x / frameDimensions["height"],
  //               landmark.y / frameDimensions["width"],
  //               landmark.z, landmark.type.name, landmark.type.index
  //           )
  //       );
  //       print("Likelihood: " + landmark.likelihood.toString());
  //     });
  //     break;
  //   }
  //   return landmarks.toList();
  // }

}