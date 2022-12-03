import 'package:flutter/material.dart';

class WorkoutItemDetails extends StatelessWidget {
  final String time;
  final String cals;
  final String difficulty;


  const WorkoutItemDetails({ required this.time, required this.cals, required this.difficulty, super.key});

  @override
  Widget build(BuildContext context) {
    return Text("$time secs   $cals cals   $difficulty", style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 10));
  }
}
