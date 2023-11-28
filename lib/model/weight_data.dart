
class WeightData {

  final int weight;
  final DateTime date;

  const WeightData(this.weight, this.date);

  factory WeightData.fromJson(Map<String,dynamic> json) {
    return WeightData(
        (json["weight"] as num).toInt(),
        DateTime.fromMillisecondsSinceEpoch(json["date"])
    );
  }

  Map<String,dynamic> toJson() {
    return {
      "weight" : weight,
      "date" : date.millisecondsSinceEpoch
    };
  }

  Map<String,dynamic> toChartData() {
    return {
      "weight" : weight,
      "date" : date
    };
  }
}