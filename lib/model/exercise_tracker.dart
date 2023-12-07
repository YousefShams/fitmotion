
class ExerciseTracker {

  final int secondsSpent;
  final int calories;
  final int exercisesNumber;
  DateTime date;
  String get id => DateTime(date.year, date.month, date.day).millisecondsSinceEpoch.toString();

  ExerciseTracker(this.secondsSpent, this.calories,
      this.exercisesNumber, this.date) {
    date = DateTime(date.year, date.month, date.day);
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
        calories+other.calories, exercisesNumber+other.exercisesNumber, date);
  }
}