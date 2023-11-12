
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/shared/services/utils.dart';

class MonthlyPlan {

  final String name;
  final String animationPath;
  final ActivityCategory category;
  int daysCompleted;
  final String id;
  final List<List<Activity>> daysExercises;
  int get daysCompletedPercentage => (daysCompleted/28*100).round();

  MonthlyPlan(this.name,this.category,this.daysCompleted,
      this.daysExercises, this.animationPath, this.id);


  factory MonthlyPlan.fromJson(Map<String,dynamic> json, int daysDone) {
    final allExercises = [...Utils.loadExercises(null).first,...Utils.loadExercises(null).last];

    final List<List<Activity>> exercises = List<List<Activity>>.from(
        json["daysExercises"].map((day) => List<Activity>.from(day.map((eMap) =>
    allExercises.firstWhere((exercise) => eMap["name"].toString().toLowerCase()
        == exercise.name.toLowerCase())..setLength(eMap['length'])))).toList());

    return MonthlyPlan(
        json["name"],
        json["category"],
        daysDone,
        exercises,
        json["animationPath"],
        json["id"]
    );
  }
}