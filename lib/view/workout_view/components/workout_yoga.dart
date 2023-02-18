import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_items_list.dart';
import 'package:onboarding/view/workout_view/components/workout_top.dart';
import '../../../model/activity_model.dart';
import '../../../view_model/workout_view_model/workout_cubit.dart';


class WorkoutYoga extends StatelessWidget {
  final List<Activity> yogaData;
  const WorkoutYoga(this.yogaData,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const WorkoutTitleAndSearch(true),
          WorkoutItems(
            posesData: yogaData,
            isYoga: true,
            isFound: WorkoutCubit.get(context).isYogaPoseFound,
          )
        ],
      ),
    );
  }
}
