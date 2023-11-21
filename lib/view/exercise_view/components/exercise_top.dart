import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../shared/constants/assets_data.dart';
import 'exercise_indicator.dart';
import 'exercise_pose_image.dart';
import 'exercise_score.dart';

class ExerciseTop extends StatelessWidget {
  final double currentScore;
  final int currentLength;
  final String imgUrl;
  final double poseLength;
  const ExerciseTop({Key? key, required this.currentScore, required this.currentLength, required this.imgUrl, required this.poseLength}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            image: DecorationImage(
              image: Image.asset(AssetsData.dumbellsImage).image,
              repeat: ImageRepeat.repeat,
              opacity: 0.65
            )
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaY: 4, sigmaX: 4),
          child: Column(
            children: [
              ExerciseIndicator(factor: currentLength/poseLength),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ExercisePoseImage(imgPath: imgUrl),
                  const Spacer(flex: 4,),
                  Expanded(flex: 5, child: ExerciseScore(score: currentScore)),
                  const SizedBox(width: 20)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
