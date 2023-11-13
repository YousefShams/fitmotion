import 'package:flutter/material.dart';
import 'package:onboarding/model/plan_type.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/components/exercise_list_screen.dart';
import 'package:onboarding/view/program_exercises_view/components/program_exercises_bloc.dart';

class ProgramExercisesScreen extends StatelessWidget {
  const ProgramExercisesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final planType = ModalRoute.of(context)!.settings.arguments as PlanType;

    return ProgramExercisesBloc(
      planType: planType,
      builder: (cubit) => ExerciseListScreen(
        exercises: cubit.poses,
        onStartPressed: cubit.onStartPressed,
        seconds: cubit.getSeconds(),
        isRecommendedList: false, title: AppStrings.getProgramTitle
        (AppStrings.categoriesStrings[cubit.category].toString()),
      ),
    );
  }
}
