
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/shared/services/utils.dart';

class DailyPlan implements Plan<Activity> {

  @override
  final String name;
  @override
  final String subtitle;
  @override
  final String animationPath;
  @override
  final ActivityCategory category;
  @override
  final String id;
  @override
  final List<Activity> exercises;
  final String title;

  DailyPlan(this.name,this.category, this.exercises,
      this.animationPath, this.id, this.subtitle, this.title);


  factory DailyPlan.fromJson(Map<String,dynamic> json) {
    final allExercises = [...Utils.loadExercises(null).first,...Utils.loadExercises(null).last];

    final List<Activity> exercises = List<Activity>.from(
        json["exercises"].map((exerciseMap) => allExercises.firstWhere(
           (exercise) => exerciseMap["name"].toString().toLowerCase()
               == exercise.name.toLowerCase())..setLength(exerciseMap['length'])
        ));

    return DailyPlan(
      json["name"],
      json["category"],
      exercises,
      json["animationPath"],
      json["id"],
      json["subtitle"],
      json['title']
    );
  }



}