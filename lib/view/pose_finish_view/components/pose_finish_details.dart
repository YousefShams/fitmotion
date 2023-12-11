import 'package:flutter/material.dart';
import 'package:fitmotion/view/pose_finish_view/components/pose_finish_info.dart';

class PoseFinishDetails extends StatelessWidget {
  final dynamic exercisesLength;
  final dynamic time;
  final String timeTitle;
  const PoseFinishDetails({Key? key,  required this.exercisesLength,
    required this.time, required this.timeTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height/22),
      child: Row(
        children: [
          Expanded(child: PoseFinishInfo(title: "Exercises", value: exercisesLength)),
          const SizedBox(width: 20),
          Expanded(child: PoseFinishInfo(title: timeTitle, value: time,reverse: true)),

        ],
      ),
    );
  }
}
