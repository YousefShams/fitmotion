import 'package:flutter/material.dart';
import 'package:onboarding/view/coach_report_view/components/coach_report_stat.dart';
import '../../../shared/services/utils.dart';
import 'coach_report_vertical_divider.dart';

class CoachReportStats extends StatelessWidget {
  final int timeSpent;
  final int exercisesLength;
  final int caloriesBurnt;
  const CoachReportStats({Key? key, required this.timeSpent, required this.exercisesLength, required this.caloriesBurnt}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CoachReportStat(value: "$exercisesLength", title: "exercises complete"),
        const CoachReportVerticalDivider(),
        CoachReportStat(value: Utils.formatSeconds(timeSpent), title: "exercises duration"),
        const CoachReportVerticalDivider(),
        CoachReportStat(value: "$caloriesBurnt", title: "calories burnt"),
      ],
    );
  }
}
