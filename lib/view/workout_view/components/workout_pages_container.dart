import 'package:flutter/material.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/view/workout_view/components/workout_fitness.dart';
import 'package:onboarding/view/workout_view/components/workout_yoga.dart';

class WorkoutPagesContainer extends StatelessWidget {
  final List<Activity> yogaData;
  final List<Activity> fitnessData;
  const WorkoutPagesContainer({required this.yogaData, required this.fitnessData, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
          children: [
            WorkoutYoga(yogaData),
            WorkoutFitness(fitnessData)
          ]
      ),
    );
  }
}
