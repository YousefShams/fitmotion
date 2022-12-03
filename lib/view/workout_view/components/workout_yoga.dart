import 'package:flutter/material.dart';
import 'package:onboarding/view/workout_view/components/workout_item.dart';
import '../../../model/pose_model.dart';
const Map difficultyWord = {0 : "easy", 1:"med", 2: "hard"};


class WorkoutYoga extends StatelessWidget {
  final List<Pose> yogaData;
  const WorkoutYoga(this.yogaData,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (_, i) => WorkoutItem(title: yogaData[i].name, image: yogaData[i].imageUrl, details: {"time": "20", "difficulty": difficultyWord[yogaData[i].difficulty] , "cals": "5"},),
        itemCount: yogaData.length,
    );
  }
}
