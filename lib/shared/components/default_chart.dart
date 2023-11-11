import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../styles/app_styles.dart';

class DefaultChart extends StatelessWidget {
  final String title;
  final String xAxisTitle;
  final String yAxisTitle;
  final List<Map<String,dynamic>> data;
  final double? maxValue;
  final String xKey;
  final String yKey;
  final Color color;
  final String? subtitle;
  final double pV;
  const DefaultChart({Key? key, this.maxValue, required this.data, required this.xKey, required this.yKey, required this.title, required this.xAxisTitle, required this.yAxisTitle, this.subtitle
  , this.pV = 50.0, this.color = AppStyles.primaryColorDarker}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: pV),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 18.0,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: (subtitle==null) ? 0 : 7),
                  (subtitle==null) ? const SizedBox.shrink() : Text(
                    subtitle!,
                    style: TextStyle(
                        fontSize: 12.0,
                        color: Colors.blueGrey[300],
                        fontWeight: FontWeight.w300
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            SfCartesianChart(
                enableAxisAnimation: true,
                zoomPanBehavior: ZoomPanBehavior(
                    enablePanning:  true,
                    enablePinching: true,
                    enableDoubleTapZooming: true,
                    zoomMode: ZoomMode.x
                ),

                primaryXAxis: CategoryAxis(
                    axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
                    maximumLabels: 10
                ),
                primaryYAxis: NumericAxis(
                    axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
                    maximum: maxValue, maximumLabels: maxValue?.ceil().toInt(),
                    decimalPlaces: 0
                ),
                tooltipBehavior: TooltipBehavior(enable: true,
                    format: "Horizontal axis: $xAxisTitle\n"
                        "Vertical axis: $yAxisTitle "
                ),
                series: <ChartSeries<Map<String,dynamic>, String>>[
                  LineSeries<Map<String,dynamic>, String>(
                      color: color,
                      dataSource: data,
                      xValueMapper: (Map<String,dynamic> trackers, _) => trackers[xKey].toString(),
                      yValueMapper: (Map<String,dynamic> trackers, _) => trackers[yKey],
                      name: "Tracker Point",
                      xAxisName: "Days of the month",
                      yAxisName: "Exercises performed each day",
                      dataLabelSettings: const DataLabelSettings(isVisible: false)
                  )
                ])
          ]
      ),
    );
  }
}
