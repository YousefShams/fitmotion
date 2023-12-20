import 'package:flutter/material.dart';
import 'package:fitmotion/view/workout_view/components/workout_details.dart';
import 'package:fitmotion/view/workout_view/components/workout_image.dart';
import 'package:fitmotion/view/workout_view/components/workout_item_conatiner.dart';
import 'package:fitmotion/view/workout_view/components/workout_title.dart';
import '../../../model/activity_model.dart';


class WorkoutItem extends StatelessWidget {
  final Activity pose;
  final bool isYoga;
  final int index;
  const WorkoutItem(this.pose, {Key? key, required this.isYoga, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: WorkoutItemContainer(
        title: WorkoutItemTitle(pose.name),
        image:  WorkoutItemImage(pose.imageUrl, type: pose.calculator.getType(), index: index),
        details: WorkoutItemDetails(
          pose : pose
        ),
        pose: pose,
        width: screenWidth*0.7,
        height: screenWidth,
      ),
    );
  }
}
