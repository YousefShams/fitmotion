import 'package:flutter/material.dart';
import 'package:onboarding/model/exercise_chart_model.dart';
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
      yAxisTitle: "Exercises performed",
      maxValue: maxValue,
      xKey:"dayOfMonth",
      yKey:"exercisesPerDay",
    );
  }
}

