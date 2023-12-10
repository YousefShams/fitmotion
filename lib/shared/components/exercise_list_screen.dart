import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import '../../model/activity_model.dart';
import 'exercise_list_bar.dart';
import 'exercise_list_button.dart';
import 'exercise_list_items_list.dart';
import 'exercise_list_no_poses.dart';
import 'exercise_list_title.dart';



class ExerciseListScreen extends StatelessWidget {

  final List<Activity> exercises;
  final Function onStartPressed;
  final int seconds;
  final bool isRecommendedList;
  final String title;

  const ExerciseListScreen({Key? key, required this.exercises,
    required this.onStartPressed, required this.seconds,
    required this.isRecommendedList, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final noPoses = exercises.isEmpty;
    return Scaffold(
      appBar: FitmotionAppBarWithBack(context),
      bottomNavigationBar: (!noPoses) ? ExerciseListButton(onPressed: onStartPressed) : null,
      body: Column(
        children: [
          ExerciseListTitle(title: title),
          (!noPoses)
              ? ExerciseListBar(exercisesSeconds: seconds, exercisesLength: exercises.length)
              : const SizedBox.shrink(),
          (!noPoses) ? ExerciseListItemsView(poses: exercises) : const SizedBox.shrink(),
          (noPoses)  ? ExerciseListNoPoses(isRecommendedList: isRecommendedList) : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
