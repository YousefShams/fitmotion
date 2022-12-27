import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class ExerciseCameraView extends StatelessWidget {
  final CameraController cameraController;
  final double height;
  final double width;
  const ExerciseCameraView(this.cameraController, this.height, this.width, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: height,
        width: width,
        child: CameraPreview(cameraController)
    );
  }
}
