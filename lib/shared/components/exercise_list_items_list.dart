import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/exercise_list_item.dart';
import '../../../model/activity_model.dart';

class ExerciseListItemsView extends StatelessWidget {
  final List<Activity> poses;
  const ExerciseListItemsView({Key? key, required this.poses}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (_,i)=> ExerciseListItem(pose: poses[i], key: UniqueKey()),//Key(poses[i].name),),
      itemCount: poses.length,
    );
  }
}
