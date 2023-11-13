import 'package:flutter/material.dart';
import 'package:onboarding/model/chart_line_object.dart';
import 'package:onboarding/model/exercise_chart_model.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import '../../../../shared/components/default_chart.dart';

class ExerciseChart extends StatelessWidget {
  final List<ExerciseChartModel> data;
  final double maxValue;
  const ExerciseChart({Key? key, required this.data, required this.maxValue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultChart(
      data: data.map((e) => e.toDatabase()).toList(),
      title: "Exercise Weekly Tracker",
      xAxisTitle: "Day in month",
      lines: const [
        ChartLineData("dayOfMonth", "exercisesPerDay", "Day in month",
            "Exercises performed", Colors.blue, "xAxisName", "yAxisName"),
        ChartLineData("dayOfMonth", "calsPerDay", "Day in month",
            "Calories burned", AppStyles.primaryColor, "xAxisName", "yAxisName"),
        ChartLineData("dayOfMonth", "minsPerDay", "Day in month",
            "Minutes spent", Colors.pinkAccent, "xAxisName", "yAxisName"),
      ],
      maxValue: maxValue,
    );
  }
}

