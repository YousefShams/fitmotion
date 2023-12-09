import 'package:flutter/material.dart';
import 'package:onboarding/model/chart_line_object.dart';
import 'package:onboarding/model/exercise_chart_model.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/default_progress_container.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../shared/components/default_chart.dart';

class ExerciseChart extends StatelessWidget {
  final List<ExerciseChartModel> data;
  final double maxValue;
  const ExerciseChart({Key? key, required this.data, required this.maxValue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProgressContainer(
      padding: const EdgeInsets.fromLTRB(0, 30, 0, 10),
      child: DefaultChart(
        data: data.map((e) => e.toChartData()).toList(),
        title: "Exercise Weekly Tracker",
        primaryXAxis: CategoryAxis(
          axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
          labelStyle: const TextStyle(fontWeight: FontWeight.w500),
        ),
        pV: 0,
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
      ),
    );
  }
}

