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
      child: Row(
        textBaseline: TextBaseline.alphabetic,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        children: [
          Row(
            textBaseline: TextBaseline.alphabetic,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            children: [
              Text(
                  "$time ",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                    color: Colors.blueGrey[800],
                  )
              ) , Text(
                  "secs",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                    color: Colors.blueGrey[700],
                  )
              )
            ],),
          Row(
            textBaseline: TextBaseline.alphabetic,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            children: [
              Text(
                  "$cals ",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                    color: Colors.blueGrey[800],
                  )
              ) , Text(
                  "cals",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                    color: Colors.blueGrey[700],
                  )
              )
            ],),
          Text(
              "$difficulty ",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 10,
                color: Colors.blueGrey[800],
              )
          ),
        ],
      ),
    );
  }
}
