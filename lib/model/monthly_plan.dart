
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/shared/services/utils.dart';

class MonthlyPlan implements Plan<List<Activity>> {

  @override
  final String name;
  @override
  final String subtitle;
  @override
  final String animationPath;
  @override
  final ActivityCategory category;
  int daysCompleted;
  @override
  final String id;
  @override
  final List<List<Activity>> exercises;
  late int selectedDayIndex;

  bool get isExercisingOnPreviousDay => selectedDayIndex < daysCompleted ;
  List<Activity> get dayExercises => exercises[selectedDayIndex];
  int get weeksCompleted => (daysCompleted/7).floor();

  int get daysCompletedPercentage => (daysCompleted/28*100).ceil();
  int get daysRemaining => 28 - daysCompleted;
  int get currentDay => daysCompleted + 1;
  bool isDone(int dayNumber) => dayNumber <= daysCompleted;
  bool isDayInFuture(int dayNumber) => dayNumber > daysCompleted+1;
  bool isCurrentDay(int dayNumber) => dayNumber == daysCompleted+1;

  MonthlyPlan(this.name,this.category,this.daysCompleted,
      this.exercises, this.animationPath, this.id, this.subtitle) {
    selectedDayIndex = daysCompleted+1;
  }

  void setDaySelectedIndex(int value) {
    selectedDayIndex = value;
  }

  factory MonthlyPlan.fromJson(Map<String,dynamic> json, int daysDone) {
    final allExercises = [...Utils.loadExercises(null).first,...Utils.loadExercises(null).last];

    final List<List<Activity>> exercises = List<List<Activity>>.from(
        json["exercises"].map((day) => List<Activity>.from(day.map((eMap) =>
    allExercises.firstWhere((exercise) => eMap["name"].toString().toLowerCase()
        == exercise.name.toLowerCase())..setLength(eMap['length'])))).toList());

    return MonthlyPlan(
        json["name"],
        json["category"],
        daysDone,
        exercises,
        json["animationPath"],
        json["id"],
        json["subtitle"]
    );
  }


}