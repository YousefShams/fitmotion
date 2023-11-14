import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_exercises_list.dart';
import '../../../model/activity_model.dart';

class AddPlanExercisesAdded extends StatelessWidget {
  final List<Activity> addedDayExercises;
  final Function onRemoveExercise;

  const AddPlanExercisesAdded({Key? key, required this.addedDayExercises,
    required this.onRemoveExercise}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: AddPlanExercisesList(
        exercises: addedDayExercises,
        color: AppStyles.primaryColor,
        buttonColor: Colors.red,
        onButtonPressed: onRemoveExercise,
        icon: Icons.close_rounded,
        search: false,
      ),
    );
  }
}
