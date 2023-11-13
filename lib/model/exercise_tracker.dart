
class ExerciseTracker {

  final int secondsSpent;
  final int calories;
  final int exercisesNumber;
  DateTime day;
  String get id => DateTime(day.year, day.month, day.day).millisecondsSinceEpoch.toString();

  ExerciseTracker(this.secondsSpent, this.calories,
      this.exercisesNumber, this.day) {
    day = DateTime(day.year, day.month, day.day);
  }

  factory ExerciseTracker.fromJson(Map<String,dynamic> json) {
    return ExerciseTracker(
        json["secondsSpent"],
        json["calories"],
        json["exercisesNumber"],
        DateTime.fromMillisecondsSinceEpoch(int.parse(json["day"])));
  }

  Map<String,dynamic> toJson() {
    return {
      "secondsSpent": secondsSpent,
      "calories": calories,
      "exercisesNumber": exercisesNumber,
      "id" : id,
      "day" : id
    };
  }

  ExerciseTracker combineTrackers(ExerciseTracker other) {
    return ExerciseTracker(secondsSpent+other.secondsSpent,
        calories+other.calories, exercisesNumber+other.exercisesNumber, day);
  }
}