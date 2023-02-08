import 'package:flutter/material.dart';
import '../../../shared/components/progress_indicator.dart';
import 'exercise_pose_image.dart';
import 'exercise_score.dart';

class ExerciseTop extends StatelessWidget {
  final double currentScore;
  final int seconds;
  final String imgUrl;
  final double poseTime;
  const ExerciseTop({Key? key, required this.currentScore, required this.seconds, required this.imgUrl, required this.poseTime}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ExercisePoseImage(imgPath: imgUrl),
            Expanded( child: ExerciseScore(score: currentScore)),
            Expanded(child:
            ProgressIndicatorWidget(
              title: "Seconds", maxValue: poseTime+0.0, value: seconds.toDouble(),
              sizeFactor: 0.15, fontSize: 10, width: 0.23,
            ))
            //Expanded( child: ExerciseSeconds(seconds: seconds),),
          ],
        ),
      ),
    );
  }
}
