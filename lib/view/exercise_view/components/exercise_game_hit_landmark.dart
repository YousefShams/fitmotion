import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';


class ExerciseGameHitLandmark extends StatelessWidget {
  final Offset offset;
  final double sWidth;
  final double sHeight;
  const ExerciseGameHitLandmark({required this.sWidth,
    required this.sHeight, required this.offset, super.key});


  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (offset.dy * sHeight) ,
      left: (offset.dx * sWidth) ,
      child: const Padding(
        padding: EdgeInsets.all(5.0),
        child: CircleAvatar(
          radius: ExerciseConsts.gameLandmarkRadius,
          backgroundColor: AppStyles.primaryColorDim,
          child: Icon(Icons.star_rounded, color: Colors.orange, size: ExerciseConsts.gameLandmarkRadius),
        ),
      ),
    );
  }
}
