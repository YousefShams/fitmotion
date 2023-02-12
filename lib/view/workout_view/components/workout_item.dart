import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/view/workout_view/components/workout_details.dart';
import 'package:onboarding/view/workout_view/components/workout_image.dart';
import 'package:onboarding/view/workout_view/components/workout_item_conatiner.dart';
import 'package:onboarding/view/workout_view/components/workout_title.dart';
import '../../../model/activity_model.dart';
import '../../../view_model/workout_view_model/workout_cubit.dart';


class WorkoutItem extends StatelessWidget {
  final Activity pose;
  const WorkoutItem(this.pose, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WorkoutItemContainer(
      title: WorkoutItemTitle(pose.name),
      image:  WorkoutItemImage(pose.imageUrl),
      details: WorkoutItemDetails(
          time: "${ExerciseConsts.exerciseTime}",
          cals: "${pose.getCalories()}",
          difficulty: WorkoutCubit.get(context).difficultyDisplay[pose.difficulty]),
      pose: pose,
      width: 140,
      height: 210,
    );
  }
}
