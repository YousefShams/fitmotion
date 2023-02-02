import 'package:flutter/material.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/view/workout_view/components/workout_items_list.dart';
import 'package:onboarding/view/workout_view/components/workout_top.dart';

import '../../../view_model/workout_view_model/workout_cubit.dart';

class WorkoutFitness extends StatelessWidget {
  final List<Activity> fitnessData;
  const WorkoutFitness(this.fitnessData, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
          children: [
            const WorkoutTitleAndSearch(false),
            WorkoutItems(posesData: fitnessData, isFound: WorkoutCubit.get(context).isFitnessPoseFound,),
          ],
        ),
    );
  }
}
