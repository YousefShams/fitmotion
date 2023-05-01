
class ExerciseChartModel {

  final int dayOfMonth;
  final int exercisesPerDay;

  const ExerciseChartModel(this.dayOfMonth, this.exercisesPerDay);

  Map<String,dynamic> toDatabase() {
    return {
      "dayOfMonth"      :dayOfMonth,
      "exercisesPerDay": exercisesPerDay
    };
  }

  factory ExerciseChartModel.fromDatabase(json) {
    return ExerciseChartModel(json["dayOfMonth"], json["exercisesPerDay"]);
  }
}