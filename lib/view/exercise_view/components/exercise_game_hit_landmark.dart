import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../model/agility_game_object.dart';
import '../../../shared/styles/app_styles.dart';


class ExerciseGameHitLandmark extends StatelessWidget {
  final AgilityGameObject gameObject;
  final double sWidth;
  final double sHeight;
  const ExerciseGameHitLandmark({required this.sWidth,
    required this.sHeight, required this.gameObject, super.key});


  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (gameObject.offset.dy * sHeight),
      left: (gameObject.offset.dx * sWidth),
      child: CircularPercentIndicator(
        radius: ExerciseConsts.gameLandmarkRadius,
        progressColor: Colors.red,
        lineWidth: 10,
        backgroundColor: AppStyles.primaryColor,
        circularStrokeCap: CircularStrokeCap.round,
        percent: 1-gameObject.percentage,
        center: Container(
          alignment: Alignment.center,
          width: (ExerciseConsts.gameLandmarkRadius-10)*2,
          height: (ExerciseConsts.gameLandmarkRadius-10)*2,
          decoration: BoxDecoration(
              color: AppStyles.primaryColor,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: AppStyles.primaryColorDarker.withOpacity(0.6),
                  blurRadius: 10, offset: const Offset(0, 0))],
              border: Border.all(width: 3, color: Colors.orange)
          ),
          child: const Icon(Icons.star_rounded, color: Colors.orange,
              size: ExerciseConsts.gameLandmarkRadius),
        ),
      ),
    );
  }
}
