import 'package:flutter/material.dart';
import 'package:onboarding/model/chart_line_object.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../shared/components/default_chart.dart';

Future showChartBottomSheet(context, List<Map<String,dynamic>> data) async {

  await showModalBottomSheet(context: context, enableDrag: false, backgroundColor: Colors.transparent,
    builder: (context) =>
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Spacer(),
                      IconButton(onPressed: (){Navigator.pop(context);},
                          iconSize: 50,icon: const Icon(Icons.arrow_drop_down_rounded,)
                      )
                    ],
                  ),
                ),

                DefaultChart(
                  data: data,
                  xAxisTitle: "Body part",
                  primaryXAxis: CategoryAxis(
                    axisLine: AxisLine(color: Colors.blueGrey[50]!, width: 3),
                    labelStyle: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  lines: const [
                    ChartLineData("name", "errorTime", "Body part name",
                    "Error duration (seconds)", Colors.redAccent, "", "")
                  ],
                  title:  "Exercise Error Tracker",
                  subtitle: "*you can zoom in for more details",
                  pV: 0,
                ),
                const SizedBox(height: 50,)
              ],
            ),
          ),
        )
  );

}