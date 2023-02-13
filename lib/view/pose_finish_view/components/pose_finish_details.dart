import 'package:flutter/material.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_info.dart';

class PoseFinishDetails extends StatelessWidget {
  final String firstTitle;
  final dynamic firstValue;
  final String  secondTitle;
  final dynamic secondValue;
  const PoseFinishDetails({Key? key, required this.firstTitle, required this.firstValue, required this.secondTitle, required this.secondValue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: PoseFinishInfo(title: firstTitle, value: firstValue)),
        const SizedBox(width: 20),
        Expanded(child: PoseFinishInfo(title: secondTitle, value: secondValue,reverse: true)),

      ],
    );
  }
}
