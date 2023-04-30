import 'package:flutter/material.dart';


class WorkoutItemDetails extends StatelessWidget {
  final String cals;
  final String difficulty;
  final String extra;
  final String extraTitle;

  const WorkoutItemDetails({ required this.extra, required this.cals, required this.difficulty, super.key, required this.extraTitle});

  @override
  Widget build(BuildContext context) {
    final boldStyle = TextStyle(fontWeight: FontWeight.w700, fontSize:  13, color: Colors.blueGrey[800]);
    final lightStyle = TextStyle(fontWeight: FontWeight.w500, fontSize: 13, color: Colors.blueGrey[700]);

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
              Text("$extra ", style: boldStyle),
              Text(extraTitle, style: lightStyle)
            ],),
          Row(
            textBaseline: TextBaseline.alphabetic,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            children: [
              Text("$cals ", style: boldStyle),
              Text("cals", style: lightStyle)
            ],),
          Text("$difficulty ", style: boldStyle),
        ],
      ),
    );
  }
}
