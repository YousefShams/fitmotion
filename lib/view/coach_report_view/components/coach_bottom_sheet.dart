import 'package:flutter/material.dart';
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
                  xKey  : "name",
                  yKey  :  "errorTime",
                  title:  "Exercise Error Tracker",
                  xAxisTitle: "Body part name",
                  yAxisTitle: "Error duration (seconds)",
                  subtitle: "*you can zoom in for more details",
                  pV: 0,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 50,)
              ],
            ),
          ),
        )
  );

}