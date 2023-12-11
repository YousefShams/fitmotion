import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import '../../../model/activity_model.dart';
import 'add_plan_exercises_list.dart';

class AddPlanExercisesSuggestions extends StatelessWidget {
  final List<Activity> searchedExercises;
  final Function onAddExercise;
  const AddPlanExercisesSuggestions({Key? key,
    required this.searchedExercises, required this.onAddExercise}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AddPlanExercisesList(
      exercises: searchedExercises,
      color: Colors.grey[400]!,
      buttonColor: AppStyles.primaryColorDark,
      onButtonPressed: onAddExercise,
      icon: Icons.check_rounded,
      search: true,
    );
  }
}
