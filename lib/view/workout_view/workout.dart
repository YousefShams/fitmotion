import 'package:flutter/material.dart';
import 'package:onboarding/model/pose_model.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view/workout_view/components/workout_pages_container.dart';
import 'package:onboarding/view/workout_view/components/workout_tap_bar.dart';
import 'components/workout_top.dart';

class WorkoutScreen extends StatelessWidget {
  final int selectedPage;
  const WorkoutScreen(this.selectedPage, {super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: selectedPage,
      length: 2,
      child: Column(
        children: [
          const WorkoutTapBar(),
          const WorkoutTitleAndSearch(),
          WorkoutPagesContainer(yogaData: [
            Pose("Workout", 0, "sdsd", "sdds", AssetsData.boatImage),
            Pose("Workout", 1, "sdsd", "sdds", AssetsData.chairImage),
            Pose("Workout", 0, "sdsd", "sdds", AssetsData.warrior2Image),
            Pose("Workout", 2, "sdsd", "sdds", AssetsData.sidePlankImage)
          ], fitnessData: [],),
        ],
      ),
    );
  }

}