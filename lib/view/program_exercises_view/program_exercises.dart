import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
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
        exercises: cubit.poses,
        onStartPressed: cubit.onStartPressed,
        seconds: cubit.getSeconds(),
        isRecommendedList: false, title: AppStrings.getProgramTitle
        (AppStrings.categoriesStrings[exercisesCategory].toString()),
      ),
    );
  }
}
