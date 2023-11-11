import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../styles/app_styles.dart';

class ProgressIndicatorWidget extends StatelessWidget {

  final String? title;
  final double minValue;
  final double maxValue;
  final double value;
  final double sizeFactor;
  final double width;
  final double fontSize;
  final Color fontColor;
  final bool showLabel;

  const ProgressIndicatorWidget({Key? key, this.title, this.minValue = 0,
    required this.maxValue, required this.value, this.sizeFactor = 0.5, this.width = 0.08, this.fontSize = 17, this.fontColor = Colors.white, this.showLabel=true}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SizedBox(
        height: MediaQuery.of(context).size.height*sizeFactor,
        child: SfRadialGauge(
          enableLoadingAnimation: true,
          title: (title != null) ? GaugeTitle(
            text: title!,
            textStyle: TextStyle(fontFamily: "Poppins", fontWeight: FontWeight.w700, fontSize: fontSize + 8, color: fontColor),
          ) : null,
          axes: <RadialAxis>[
            RadialAxis(
              showTicks: false,
              showLabels: showLabel,
              maximumLabels: 0,
              showLastLabel: true,
              labelOffset: 13,
              minimum: minValue,
              maximum: maxValue,
              axisLabelStyle: GaugeTextStyle(fontFamily: "Poppins", fontWeight: FontWeight.w700, color: fontColor),
              axisLineStyle: AxisLineStyle(color: Colors.blueGrey[100], cornerStyle: CornerStyle.bothCurve),
              pointers: <GaugePointer>[
                RangePointer(
                  enableAnimation: true,
                  value: value,
                  width: width,
                  sizeUnit: GaugeSizeUnit.factor,
                  cornerStyle: CornerStyle.bothCurve,
                  gradient: const SweepGradient(colors: [AppStyles.primaryColor,AppStyles.primaryColorDarker]),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
