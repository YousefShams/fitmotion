import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/landmark_model.dart';


class ExerciseAgilityPartLandmark extends StatelessWidget {
  final Landmark landmark;
  final double sWidth;
  final double sHeight;
  const ExerciseAgilityPartLandmark({super.key, required this.sWidth,
    required this.sHeight, required this.landmark});


  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (landmark.y * sHeight) - 10,
      right: sWidth - (landmark.x * sWidth) - 10,
      child: Container(
        width: ExerciseConsts.agilityPartRadius*2,
        height: ExerciseConsts.agilityPartRadius*2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orange,
          border: Border.all(width: 3, color: Colors.white)
        ),
      ),
    );
  }
}
