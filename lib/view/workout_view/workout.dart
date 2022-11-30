import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_tab_view.dart';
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
        children: const [
          WorkoutTapBar(),
          WorkoutTop(),
          WorkoutTabView(),
        ],
      ),
    );
  }

}