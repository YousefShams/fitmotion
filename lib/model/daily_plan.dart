import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/utils.dart';

class DailyPlan implements Plan<Activity> {

  @override
  final String name;
  @override
  final String subtitle;
  @override
  final String animationPath;
  @override
  final String id;
  @override
  final List<Activity> exercises;
  @override
  final bool public;
  @override
  final String dbKey = DBKeys.communityDailyPlansKey;
  @override
  String get userDbKey => DBKeys.savedDailyPlansKey;

  final String title;

  DailyPlan(this.name,this.exercises, this.animationPath, this.id,
      this.subtitle, this.title, this.public);

  Map<String,dynamic> toJson() {
    return {
      "name" : name,
      "subtitle" : subtitle,
      "animationPath" : animationPath,
      "id" : id,
      "title" : title,
      "public" : public,
      "exercises" : exercises.map((e) => {'name':e.name,
        'length':e.length}).toList(),
    };
  }

  factory DailyPlan.fromJson(Map<String,dynamic> json) {
    final allExercises = [...Utils.loadExercises(null).first,...Utils.loadExercises(null).last];

    final List<Activity> exercises = List<Activity>.from(
        json["exercises"].map((exerciseMap) => allExercises.firstWhere(
           (exercise) => exerciseMap["name"].toString().toLowerCase()
               == exercise.name.toLowerCase())..setLength(exerciseMap['length'])
        ));

    return DailyPlan(
      json["name"],
      exercises,
      json["animationPath"],
      json["id"],
      json["subtitle"],
      json['title'],
      json["public"] ?? false
    );
  }


  DailyPlan copyWith(List<Activity> newExercises) {
    return DailyPlan(name, newExercises, animationPath,
        id, subtitle, title, public);
  }



}