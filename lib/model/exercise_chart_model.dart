
class ExerciseChartModel {

  final int dayOfMonth;
  final int exercisesPerDay;
  final int calsPerDay;
  final double minsPerDay;

  const ExerciseChartModel(this.dayOfMonth, this.exercisesPerDay,
      this.calsPerDay, this.minsPerDay);

  Map<String,dynamic> toDatabase() {
    return {
      "dayOfMonth" : dayOfMonth,
      "exercisesPerDay" : exercisesPerDay,
      "calsPerDay": calsPerDay,
      "minsPerDay": minsPerDay
    };
  }

  factory ExerciseChartModel.fromDatabase(json) {
    return ExerciseChartModel(json["dayOfMonth"], json["exercisesPerDay"],
        json["calsPerDay"], json["minsPerDay"]
    );
  }

  Map<String,dynamic> toChartData() {
    return {
      "dayOfMonth" : dayOfMonth.toString(),
      "exercisesPerDay" : exercisesPerDay,
      "calsPerDay": calsPerDay,
      "minsPerDay": minsPerDay
    };
  }
}