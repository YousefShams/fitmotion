import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import '../../model/activity_model.dart';
import 'exercise_list_bar.dart';
import 'exercise_list_button.dart';
import 'exercise_list_items_list.dart';
import 'exercise_list_no_poses.dart';
import 'exercise_list_title.dart';



class ExerciseListScreen extends StatelessWidget {

  final List<Activity> poses;
  final Function onStartPressed;
  final int seconds;
  final bool isRecommendedList;

  const ExerciseListScreen({Key? key, required this.poses, required this.onStartPressed, required this.seconds, required this.isRecommendedList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final noPoses = poses.isEmpty;
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      bottomNavigationBar: (!noPoses) ? ExerciseListButton(onPressed: onStartPressed) : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ExerciseListTitle(isRecommendedList: isRecommendedList),
            (!noPoses) ? ExerciseListBar(exercisesSeconds: seconds, exercisesLength: poses.length,) : const SizedBox.shrink(),
            (!noPoses) ? ExerciseListItemsView(poses: poses) : const SizedBox.shrink(),
            (noPoses)  ? ExerciseListNoPoses(isRecommendedList: isRecommendedList) : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
