import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class ExerciseSkip extends StatelessWidget {
  final VoidCallback onSkip;
  const ExerciseSkip({Key? key, required this.onSkip}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0.5, 0.95),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: MaterialButton(
          onPressed: onSkip,
          elevation: 0,
          minWidth: double.infinity,
          splashColor: AppStyles.primaryColor.withOpacity(0.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          color: Colors.white,
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 7, horizontal: 20),
            child: Text(
              "Done", textAlign: TextAlign.center,
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700,
                  color: AppStyles.primaryColorDarker),
            ),
          ),
        ),
      ),
    );
  }
}
