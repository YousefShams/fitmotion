import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class ExerciseCameraView extends StatelessWidget {
  final CameraController? cameraController;
  final double sizingFactor;
  final double height;
  final double width;
  const ExerciseCameraView(this.cameraController, this.sizingFactor,
      this.height, this.width, {Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    return Container(
      height: height/sizingFactor,
      width: width/sizingFactor,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(width: 5, color: Colors.grey[500]!.withOpacity(0.25))
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(9),
          child: CameraPreview(cameraController!))
    );
  }
}
