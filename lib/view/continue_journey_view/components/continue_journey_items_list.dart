import 'package:flutter/material.dart';

import '../../../model/activity_model.dart';
import 'continue_journey_item.dart';

class ContinueJourneyItemsView extends StatelessWidget {
  final List<Activity> poses;
  const ContinueJourneyItemsView({Key? key, required this.poses}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (_,i)=> ContinueJourneyItem(pose: poses[i], key: UniqueKey()),//Key(poses[i].name),),
      itemCount: poses.length,
      onReorder: (int oldIndex, int newIndex) {},
    );
  }
}
