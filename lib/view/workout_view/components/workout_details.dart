import 'package:flutter/material.dart';

class WorkoutItemDetails extends StatelessWidget {
  final String time;
  final String cals;
  final String difficulty;


  const WorkoutItemDetails({ required this.time, required this.cals, required this.difficulty, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, top: 7),
      child: Text(
          "$time secs   $cals cals   $difficulty",
          style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 10,
              color: Colors.blueGrey[800],
          )
      ),
    );
  }
}
