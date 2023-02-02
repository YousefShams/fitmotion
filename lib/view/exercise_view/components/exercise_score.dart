import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ExerciseScore extends StatelessWidget {
  final double score;
  const ExerciseScore({Key? key, required this.score}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontWeight: FontWeight.w700, color: Colors.white);
    const styleScore = TextStyle(fontWeight: FontWeight.w700, color: AppStyles.primaryColor);

    return Align(
      alignment: Alignment.topRight,
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.fromLTRB(0,47,20,0),
          padding: const EdgeInsets.all(7),
          width: 110, height: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: AppStyles.boxShadow(),
            border: Border.all(color: AppStyles.primaryColor, width: 2),
            color: Colors.black.withOpacity(0.5)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text("Score", style: style),
              Text("${score.round()}", style: styleScore)
            ],
          ),
        ),
      ),
    );
  }
}
