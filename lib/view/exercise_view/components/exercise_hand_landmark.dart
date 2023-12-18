import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/landmark_model.dart';


class ExerciseHandLandmark extends StatelessWidget {
  final Landmark landmark;
  final double sWidth;
  final double sHeight;
  const ExerciseHandLandmark({super.key, required this.sWidth,
    required this.sHeight, required this.landmark});


  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (landmark.y * sHeight) - 10,
      right: sWidth - (landmark.x * sWidth) - 10,
      child: Container(
        width: ExerciseConsts.agilityHandRadius*2,
        height: ExerciseConsts.agilityHandRadius*2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orange,
          border: Border.all(width: 3, color: Colors.white)
        ),
      ),
    );
  }
}
