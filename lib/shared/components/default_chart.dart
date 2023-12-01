import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../model/chart_line_object.dart';

class DefaultChart extends StatelessWidget {
  final String title;
  final List<ChartLineData> lines;
  final List<Map<String,dynamic>> data;
  final double? maxValue;
  final String? subtitle;
  final String xAxisTitle;
  final double pV;
  final ChartAxis primaryXAxis;
  final Widget? action;
  const DefaultChart({Key? key, this.maxValue, required this.data,
    required this.title, this.subtitle, required this.primaryXAxis,
    this.pV = 50.0, required this.lines, required this.xAxisTitle,
    this.action,}) : super(key: key);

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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      (action!=null) ? action! : const SizedBox.shrink()
                    ],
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
                primaryXAxis: primaryXAxis,
                primaryYAxis: NumericAxis(
                  axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
                  maximumLabels: 10, decimalPlaces: 0
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                legend: Legend(
                  isVisible: true, position: LegendPosition.bottom,
                  alignment: ChartAlignment.near,
                  overflowMode: LegendItemOverflowMode.wrap
                ),
                series: List.generate(lines.length, (i) =>
                    LineSeries(
                      color: lines[i].color,
                      dataSource: data,
                      animationDuration: 300,
                      xValueMapper: (Map<String,dynamic> trackers, _) => trackers[lines[i].xKey],
                      yValueMapper: (Map<String,dynamic> trackers, _) => trackers[lines[i].yKey],
                      name: "$xAxisTitle : ${lines[i].yAxisTitle}",
                      markerSettings: const MarkerSettings(isVisible: true),
                      xAxisName: lines[i].xAxisName,
                      yAxisName: lines[i].yAxisName,
                      legendItemText: lines[i].yAxisTitle,
                      legendIconType: LegendIconType.horizontalLine,
                      isVisibleInLegend: true,
                      enableTooltip: true,
                    )
                )
            )
          ]
      ),
    );
  }
}
