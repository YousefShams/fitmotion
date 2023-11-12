import 'package:flutter/material.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/components/exercise_list_screen.dart';
import 'package:onboarding/shared/enums/exercise_mode.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';

class MonthlyPlanExercisesScreen extends StatelessWidget {
  const MonthlyPlanExercisesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final monthlyPlan = ModalRoute.of(context)!.settings.arguments as MonthlyPlan;
    final exercises = monthlyPlan.daysExercises[monthlyPlan.daysCompleted];
    return ExerciseListScreen(
      exercises: exercises,
      onStartPressed: (context) {
        ExerciseVariables.setExerciseMode(ExerciseMode.monthlyPlan);
        ExerciseVariables.setPlan(monthlyPlan);
        ExerciseVariables.setExercises(exercises);
        Navigator.pushNamed(context, AppRoutes.exerciseRoute, arguments: exercises.first);
      },
      seconds: exercises.isEmpty ? 0 : exercises.fold(0, (prev, curr) => prev+curr.time),
      isRecommendedList: false,
      title: AppStrings.getMonthlyPlanTitle(monthlyPlan.name,monthlyPlan.daysCompleted),
    );
  }
}
