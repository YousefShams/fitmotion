import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';

class ExerciseListTitle extends StatelessWidget {
  const ExerciseListTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const WavyTitle(
      title: "Daily Exercises",
    );
  }
}
