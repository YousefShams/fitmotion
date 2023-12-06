import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/utils.dart';

class MonthlyPlan implements Plan<List<Activity>> {

  @override
  final String name;
  @override
  final String subtitle;
  @override
  final String animationPath;
  @override
  final bool public;
  @override
  final String dbKey = DBKeys.communityMonthlyPlansKey;
  @override
  String get userDbKey => DBKeys.savedMonthlyPlansKey;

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

  MonthlyPlan(this.name,this.daysCompleted,
      this.exercises, this.animationPath, this.id, this.subtitle, this.public) {
    selectedDayIndex = daysCompleted+1;
  }

  void setDaySelectedIndex(int value) {
    selectedDayIndex = value;
  }

  Map<String,dynamic> toJson() {
    return {
      "name" : name,
      "subtitle" : subtitle,
      "animationPath" : animationPath,
      "id" : id,
      "exercises" : exercises.map((day) => day.map((e) => {'name':e.name,
        'length':e.length}).toList()).toList(),
    };
  }



  factory MonthlyPlan.fromJson(Map<String,dynamic> json) {
    final allExercises = [...Utils.loadExercises(null).first,...Utils.loadExercises(null).last];

    final List<List<Activity>> exercises = List<List<Activity>>.from(
        json["exercises"].map((day) => List<Activity>.from(day.map((eMap) =>
    allExercises.firstWhere((exercise) => eMap["name"].toString().toLowerCase()
        == exercise.name.toLowerCase())..setLength(eMap['length'])))).toList());

    return MonthlyPlan(
      json["name"],
      LocalApi.getPlanDaysCompleted(json["id"]),
      exercises,
      json["animationPath"],
      json["id"],
      json["subtitle"],
      json["public"] ?? false
    );
  }


  MonthlyPlan copyWith(List<List<Activity>> newExercises) {
    return MonthlyPlan(name, daysCompleted, newExercises,
        animationPath, id, subtitle, public);
  }
}