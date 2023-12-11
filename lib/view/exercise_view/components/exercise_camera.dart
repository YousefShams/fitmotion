import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class ExerciseCameraView extends StatelessWidget {
  final CameraController? cameraController;
  final double sizingFactor;
  final double aspectRatio;
  const ExerciseCameraView(this.cameraController, this.sizingFactor,
      this.aspectRatio, {Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation==Orientation.portrait;
    var width = isPortrait ? MediaQuery.of(context).size.width / sizingFactor
        : MediaQuery.of(context).size.height*aspectRatio/sizingFactor;
    var height = isPortrait ? 1/aspectRatio*width : MediaQuery.of(context).size.height;

    return SizedBox(
      height: height,
      width: width,
      child: CameraPreview(cameraController!)
    );
  }
}
