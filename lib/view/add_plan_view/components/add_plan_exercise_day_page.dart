import 'package:flutter/material.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_exercises_added.dart';
import 'package:onboarding/view_model/add_plan_view_model/cubit.dart';
import '../../../shared/components/page_subtitle.dart';
import '../../../shared/constants/app_strings.dart';
import 'add_plan_exercise_fields.dart';

class AddPlanExercisePage extends StatelessWidget {
  final AddPlanCubit cubit;

  const AddPlanExercisePage({Key? key,
    required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageSubtitle(subtitle: AppStrings.planDayExercises(cubit.currentPage)),
          AddPlanExerciseFields(cubit: cubit),
          AddPlanExercisesAdded(
            addedDayExercises: cubit.daysExercises[cubit.currentPage-1],
            onRemoveExercise: cubit.onRemoveExercise
          )
        ],
      ),
    );
  }
}

