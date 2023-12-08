import 'dart:math';

import 'package:flutter/material.dart';
import 'package:onboarding/model/landmark_model.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../shared/styles/app_styles.dart';


class ExerciseCircleLandmark extends StatelessWidget {
  final Landmark landmark;
  final double radius;
  final double sWidth;
  final double sHeight;
  final double percentage;
  final Color inactiveProgressColor;
  const ExerciseCircleLandmark({required this.percentage, required this.sWidth,
    required this.sHeight, required this.landmark,
    required this.radius, super.key, required this.inactiveProgressColor});


  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (landmark.y * sHeight)-10,
      right: sWidth - (landmark.x * sWidth)-10,
      child: SizedBox(
        width: radius*2,
        height: radius*2,
        child: Align(
          alignment: Alignment.topCenter,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              CircularPercentIndicator(
                radius: radius,
                progressColor: AppStyles.primaryColorDarker,
                backgroundColor: inactiveProgressColor,
                lineWidth: 8,
                circularStrokeCap: CircularStrokeCap.round,
                percent: percentage/100,
                center: CircleAvatar(
                  radius: radius*0.63,
                  backgroundColor: Colors.white.withOpacity(0.9),
                  child: FittedBox(
                    child: Text("${min(percentage,99).floor()}", textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w700),),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
