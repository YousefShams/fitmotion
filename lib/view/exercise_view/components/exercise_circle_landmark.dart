import 'dart:math';

import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/landmark_model.dart';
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
    const threshold = ExerciseConsts.yogaAccuracyThreshold;
    return Positioned(
      top: (landmark.y * sHeight) - 10,
      right: sWidth - (landmark.x * sWidth) - 10,
      child: Transform.scale(
        scale: 1+(min(100-percentage,threshold)/threshold*0.75),
        child: CircularPercentIndicator(
          radius: radius,
          progressColor: AppStyles.primaryColor,
          backgroundColor: inactiveProgressColor,
          lineWidth: 5,
          circularStrokeCap: CircularStrokeCap.round,
          percent: percentage/100,
          center: CircleAvatar(
            radius: radius*0.63,
            backgroundColor: Colors.white.withOpacity(0.9),
            child: FittedBox(
              child: Text(
                "${min(percentage,99).floor()}", textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w700)
              ),
            ),
          ),
        ),
      ),
    );
  }
}
