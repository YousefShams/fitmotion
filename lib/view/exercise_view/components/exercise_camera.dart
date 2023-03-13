import 'dart:ui';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class ExerciseCameraView extends StatelessWidget {
  final CameraController? cameraController;
  final double height;
  final double width;
  const ExerciseCameraView(this.cameraController, this.height, this.width, {Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
            height: height,
            width: width,
            child: CameraPreview(cameraController!)
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            width: width,
            height: height,
            padding: EdgeInsets.zero,
            color: Colors.black.withOpacity(0.55),
          ),
        ),
      ],
    );
  }
}
