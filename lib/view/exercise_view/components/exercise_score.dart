import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    const color = Color(0xFFFF9737);
    const colorLighter = Color(0xFFFFD960);
    const styleScore = TextStyle(fontSize: 22, fontWeight: FontWeight.w600,
        color: colorLighter);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 140,
        height: 62,
        margin: const EdgeInsets.only(left: 16),
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: AppStyles.boxShadow(color: color),
          border: Border.all(color: colorLighter, width: 2),
          color: Colors.black.withOpacity(0.5)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(child: SvgPicture.asset(AssetsData.score, alignment: Alignment.centerLeft)),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(getScoreText(), textAlign: TextAlign.start,
                  style: styleScore),
            ),
          ],
        ),
      ),
    );
  }
}
