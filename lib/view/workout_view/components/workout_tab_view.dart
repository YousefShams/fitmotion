import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_fitness.dart';
import 'package:onboarding/view/workout_view/components/workout_yoga.dart';

class WorkoutTabView extends StatelessWidget {
  const WorkoutTabView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
          children: [
            WorkoutYoga(),
            WorkoutFitness()
          ]
      ),
    );
  }
}
