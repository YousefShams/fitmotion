import 'package:camera/camera.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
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
    final borderSide = BorderSide(width: 4, color: AppStyles.primaryColor.withOpacity(1));
    return Container(
      height: height/sizingFactor,
      width: width/sizingFactor,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: AppStyles.primaryColor.withOpacity(0.8),
            offset: const Offset(0, -10), blurRadius:30)],
        border: Border(top: borderSide, left: borderSide, right: borderSide,
            bottom: borderSide)
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: CameraPreview(cameraController!)
      )
    );
  }
}
