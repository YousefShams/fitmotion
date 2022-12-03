import 'package:flutter/material.dart';
import 'package:onboarding/model/pose_model.dart';

class WorkoutFitness extends StatelessWidget {
  final List<Pose> fitnessData;
  const WorkoutFitness(this.fitnessData, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (fitnessData.isEmpty) ?
      const Center(
      child: Text("Fitness"),
    ) : ListView.builder(itemBuilder: (cont, i)=>Text("$i"));
  }
}
