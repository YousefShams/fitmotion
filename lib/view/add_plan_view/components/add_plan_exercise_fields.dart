import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/components/default_text_field.dart';
import '../../../shared/constants/app_strings.dart';
import '../../../view_model/add_plan_view_model/cubit.dart';
import 'add_plan_exercises_suggestions.dart';

class AddPlanExerciseFields extends StatelessWidget {
  const AddPlanExerciseFields({
    super.key, required this.cubit,
  });

  final AddPlanCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DefaultTextField(
            key: const Key("1"),
            controller: cubit.exerciseNameController,
            action: TextInputAction.done,
            focusNode: cubit.nameFocusNode,
            hint: AppStrings.exerciseName,
            icon: Icons.fitness_center_rounded,
            onChanged: cubit.onExerciseNameChange,
            padding: false,
          ),
          DefaultTextField(
            key: const Key("2"),
            focusNode: cubit.durationFocusNode,
            controller: cubit.exerciseDurationController,
            hint: cubit.exerciseHintText,
            icon: Icons.timer_rounded,
            keyboardType: TextInputType.number,
            action: TextInputAction.done,
            inputFormatter: [FilteringTextInputFormatter.digitsOnly],
            padding: false,
          ),
          AddPlanExercisesSuggestions(
              searchedExercises:cubit.searchedExercises,
              onAddExercise: cubit.onAddExercise
          ),
        ],
      ),
    );
  }
}
