import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class ExerciseScore extends StatelessWidget {
  final double score;
  const ExerciseScore({Key? key, required this.score}) : super(key: key);

  String getScoreText() {
    if(score >= 1000) {
      return "${(score/1000).toStringAsFixed(1)}K";
    }
    else {
      String scoreTextView = score.round().toString();
      while(scoreTextView.length < 3) {
        scoreTextView = "0$scoreTextView";
      }
      return scoreTextView;
    }
  }

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white);
    const styleScore = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppStyles.primaryColor);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width/2.5,
        height: 60,
        margin: const EdgeInsets.only(left: 16),
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: AppStyles.boxShadow(),
          border: Border.all(color: AppStyles.primaryColor, width: 2),
          color: Colors.black.withOpacity(0.5)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(flex: 7, child: FittedBox(
                alignment: AlignmentDirectional.centerEnd,
                child: Text("Score", style: style)
            )),
            const SizedBox(width: 10),
            Expanded(flex: 5, child: FittedBox(alignment: AlignmentDirectional.center,
                child: Text(getScoreText(), style: styleScore))),
          ],
        ),
      ),
    );
  }
}
