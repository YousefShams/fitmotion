import 'package:flutter/material.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/shared/components/exercise_list_screen.dart';
import 'package:onboarding/view/program_exercises_view/components/program_exercises_bloc.dart';

class ProgramExercisesScreen extends StatelessWidget {
  const ProgramExercisesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dailyPlan = ModalRoute.of(context)!.settings.arguments as DailyPlan;

    return ProgramExercisesBloc(
      dailyPlan: dailyPlan,
      builder: (cubit) => ExerciseListScreen(
        exercises: cubit.plan.exercises,
        onStartPressed: cubit.onStartPressed,
        seconds: cubit.getSeconds(),
        isRecommendedList: false,
        title: cubit.plan.name,
      ),
    );
  }
}
