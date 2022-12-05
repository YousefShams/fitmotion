import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_items_list.dart';
import 'package:onboarding/view/workout_view/components/workout_top.dart';
import '../../../model/pose_model.dart';
import '../../../view_model/workout_view_model/workout_cubit.dart';


class WorkoutYoga extends StatelessWidget {
  final List<Pose> yogaData;
  const WorkoutYoga(this.yogaData,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const WorkoutTitleAndSearch(true),
          WorkoutItems(posesData: yogaData, isFound: WorkoutCubit.get(context).isYogaPoseFound,)
        ],
      ),
    );
  }
}
