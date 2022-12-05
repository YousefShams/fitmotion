import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_item.dart';
import 'package:onboarding/view/workout_view/components/workout_pose_not_found.dart';
import 'package:onboarding/view_model/workout_view_model/workout_cubit.dart';
import '../../../model/pose_model.dart';


class WorkoutYoga extends StatelessWidget {
  final List<Pose> yogaData;
  const WorkoutYoga(this.yogaData,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (WorkoutCubit.get(context).isPoseFound) {
      return GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (_, i) => WorkoutItem(title: yogaData[i].name, image: yogaData[i].imageUrl, details: {"time": "20", "difficulty": WorkoutCubit.get(context).difficultyDisplay[yogaData[i].difficulty] , "cals": "5"},),
        itemCount: yogaData.length,
      );
    }
    else {
      return const WorkoutPoseNotFound();
    }
  }
}
