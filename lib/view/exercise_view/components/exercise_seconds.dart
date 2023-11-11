import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class ExerciseSeconds extends StatelessWidget {
  final int seconds;
  const ExerciseSeconds({Key? key, required this.seconds}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontWeight: FontWeight.w700, color: Colors.white);
    const styleScore = TextStyle(fontWeight: FontWeight.w700, color: AppStyles.primaryColor);

    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.fromLTRB(0,47,20,0),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: AppStyles.boxShadow(),
            border: Border.all(color: AppStyles.primaryColor, width: 2),
            color: Colors.black.withOpacity(0.5)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text("Seconds", style: style),
            Text("$seconds", style: styleScore)
          ],
        ),
      ),
    );
  }
}
