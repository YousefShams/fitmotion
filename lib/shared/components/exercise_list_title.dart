import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';

class ExerciseListTitle extends StatelessWidget {
  final String title;
  const ExerciseListTitle({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WavyTitle(
      title: title,
    );
  }
}
