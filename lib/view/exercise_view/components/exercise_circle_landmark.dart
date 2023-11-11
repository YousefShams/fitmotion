import 'package:flutter/material.dart';
import 'package:onboarding/model/landmark_model.dart';
import '../../../shared/styles/app_styles.dart';


class ExerciseCircleLandmark extends StatelessWidget {
  final Landmark landmark;
  final double radius;
  final double sWidth;
  final double sHeight;
  final dynamic content;

  const ExerciseCircleLandmark({required this.content, required this.sWidth,
    required this.sHeight, required this.landmark,  required this.radius, super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: landmark.y * sHeight,
      right: landmark.x * sWidth,
      child: SizedBox(
        width: radius*2,
        height: radius*2,
        child: Align(
          alignment: Alignment.center,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: radius,
                backgroundColor: AppStyles.primaryColorDarker,
              ),
              Align(
                alignment: Alignment.center,
                child: FittedBox(
                  child: Text("$content", style: AppStyles.landmarkTypeStyle()),
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}
