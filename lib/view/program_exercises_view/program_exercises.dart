import 'package:flutter/material.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/shared/components/exercise_list_screen.dart';
import 'package:onboarding/view/program_exercises_view/components/program_exercises_bloc.dart';

class ProgramExercisesScreen extends StatelessWidget {
  const ProgramExercisesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final exercisesCategory = ModalRoute.of(context)!.settings.arguments as ActivityCategory;

    return ProgramExercisesBloc(
      exercisesCategory: exercisesCategory,
      builder: (cubit) => ExerciseListScreen(
          poses: cubit.poses, onStartPressed: cubit.onStartPressed, seconds: cubit.getSeconds(),
          isRecommendedList: false, title: "${categoriesStrings[exercisesCategory]} Plan",
      ),
    );
  }
}
