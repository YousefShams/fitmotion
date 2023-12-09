import 'dart:math';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:onboarding/model/chart_line_object.dart';
import 'package:onboarding/model/weight_data.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/components/default_text_field.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/default_progress_container.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../shared/components/default_chart.dart';

class WeightChart extends StatelessWidget {
  final List<WeightData> data;
  final double maxValue;
  final TextEditingController controller;
  final Function() onWeightSubmit;

  const WeightChart({Key? key, required this.data,
    required this.maxValue, required this.controller,
    required this.onWeightSubmit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProgressContainer(
      padding: const EdgeInsets.fromLTRB(0, 30, 2, 15),
      child: DefaultChart(
        data: data.map((e) => e.toChartData()).toList(),
        title: "Weight Tracker",
        primaryXAxis: DateTimeAxis(
          axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
          labelStyle: const TextStyle(fontWeight: FontWeight.w500),
        ),
        xAxisTitle: "Date",
        pV: 0,
        lines: const [ChartLineData('date', 'weight', 'Date', 'Weight (KG)',
          AppStyles.primaryColorDarker, 'Date', 'Weight (KG')
        ],
        minimum: data.isEmpty ? 30 : min(30, data.map((e) => e.weight).min.toDouble()),
        action: FloatingActionButton.small(
          elevation: 0,
          child: const Icon(Icons.add_rounded, color: Colors.white),
          onPressed: () {
            showModalBottomSheet(
                context: context,
                showDragHandle: true,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                builder: (_) => ClipRRect(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
                  child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      width: double.maxFinite, color: Theme.of(context).scaffoldBackgroundColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          const PageTitle("Add New Weight"),
                          const SizedBox(height: 20),
                          DefaultTextField(
                            keyboardType: TextInputType.number,
                            action: TextInputAction.done,
                            hint: "Add a Weight (KG)",
                            icon: FontAwesomeIcons.weightScale,
                            controller: controller,
                            inputFormatter: [FilteringTextInputFormatter.digitsOnly]
                          ),
                          const Spacer(),
                          DefaultButton(text: AppStrings.done, onPressed: onWeightSubmit,
                              size: 20, expanded: true),
                          const SizedBox(height: 20),
                        ],
                      )
                  ),
                )
            );
          },
        ),


      ),
    );

    /*
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Weight Tracker",
                    style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 18.0,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                    ),
                  ),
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
                primaryXAxis: DateTimeAxis(),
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
                series: [
                  LineSeries(
                    color: AppStyles.primaryColorDarker,
                    dataSource: data.map((e) => e.toChartData()).toList(),
                    animationDuration: 200,
                    xValueMapper: (Map<String,dynamic> tracker, _) => tracker['date'],
                    yValueMapper: (Map<String,dynamic> tracker, _) => tracker['weight'],
                    markerSettings: const MarkerSettings(isVisible: true),
                    name: "Date : Weight",
                    xAxisName: "Date",
                    yAxisName: "Weight",
                    legendItemText: "Weight",
                    legendIconType: LegendIconType.horizontalLine,
                    isVisibleInLegend: true,
                    enableTooltip: true,
                  )
                ]
            )
          ]
      ),
    );
     */
  }
}

