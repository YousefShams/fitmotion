import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/default_animation.dart';
import 'package:onboarding/shared/components/exercise_list_item.dart';
import '../../../model/activity_model.dart';

class ExerciseListItemsView extends StatelessWidget {
  final List<Activity> poses;
  const ExerciseListItemsView({Key? key, required this.poses}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemBuilder: (_,i)=> DefaultAnimationWidget(
            offsetStartX: 20*(i+1),
            translationMs: 300,
            child: ExerciseListItem(pose: poses[i], key: UniqueKey())),//Key(poses[i].name),),
        itemCount: poses.length,
      ),
    );
  }
}
