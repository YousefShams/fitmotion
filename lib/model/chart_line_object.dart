
import 'dart:ui';

class ChartLineData {
  final String xKey;
  final String yKey;
  final String xAxisTitle;
  final String yAxisTitle;
  final String xAxisName;
  final String yAxisName;
  final Color color;

  const ChartLineData(this.xKey, this.yKey, this.xAxisTitle, this.yAxisTitle,
      this.color, this.xAxisName, this.yAxisName);
}