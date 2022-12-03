import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_details.dart';
import 'package:onboarding/view/workout_view/components/workout_image.dart';
import 'package:onboarding/view/workout_view/components/workout_item_conatiner.dart';
import 'package:onboarding/view/workout_view/components/workout_title.dart';


class WorkoutItem extends StatelessWidget {
  final String title;
  final String image;
  final Map<String,String> details;

  const WorkoutItem({required this.title, required this.image, required this.details,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: WorkoutItemContainer(
        title: WorkoutItemTitle(title),
        image:  WorkoutItemImage(image),
        details: WorkoutItemDetails(time: details["time"]!, cals:details["cals"]!, difficulty:details["difficulty"]!),
        width: 140,
        height: 200,
      ),
    );
  }
}
