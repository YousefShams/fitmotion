import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:fitmotion/view/workout_view/components/workout_item.dart';
import 'package:fitmotion/view/workout_view/components/workout_pose_not_found.dart';
import '../../../model/activity_model.dart';

class WorkoutItems extends StatelessWidget {

  final List<Activity> posesData;
  final bool isFound;
  final bool isYoga;
  const WorkoutItems({Key? key, required this.posesData, required this.isFound, required this.isYoga}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    if(!isFound) {
      return const WorkoutPoseNotFound();
    }

    else if(posesData.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 180 ,horizontal: 8.0),
        child: Text("Coming Soon..", style: AppStyles.infoMessageStyle(),),
      );
    }

    else {
      return Padding(
        padding: EdgeInsets.only(top: screenWidth/8),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(20,10,20,0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: screenWidth/30,
            mainAxisSpacing: 40,
            mainAxisExtent: screenWidth/1.45
          ),
          itemBuilder: (_, i) => WorkoutItem(posesData[i], isYoga: isYoga,
            index: i, key: Key(posesData[i].name),),
          itemCount: posesData.length,
        ),
      );
    }
  }
}
