import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';

class ExerciseListTitle extends StatelessWidget {
  final bool isRecommendedList;
  const ExerciseListTitle({Key? key, required this.isRecommendedList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WavyTitle(
      title: (isRecommendedList) ? "Daily Exercises" : "Plan Exercises",
    );
  }
}
