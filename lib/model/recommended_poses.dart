import 'package:onboarding/data/exercises/poses_data.dart';
import 'package:onboarding/model/activity_model.dart';

import '../data/exercises/fitness_data.dart';
import 'fitness_activity_model.dart';
import 'yoga_activity_model.dart';

class RecommendedPoses {

  final List<String> poseNames;
  final int year;
  final int month;
  final int day;

  RecommendedPoses(this.poseNames, this.year, this.month, this.day);


  Map<String, dynamic> toDatabase() {
    return {
      "poseNames": poseNames,
      "year" : year,
      "month": month,
      "day": day
    };
  }

  factory RecommendedPoses.fromDatabase(json) {
    return RecommendedPoses(
        json["poseNames"],
        json["year"],
        json["month"],
        json["day"]
    );
  }

  DateTime getDate() {
   return DateTime(year,month,day);
  }

  List<Activity> getPoses() {
    final yoga = YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList();
    final fitness = FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList();
    final allPoses =  [...yoga, ...fitness];

    List<Activity> recommendedPoses = [];

    for (var poseName in poseNames) {
      for (Activity pose in allPoses) {
        if(poseName == pose.name) recommendedPoses.add(pose);
      }
    }

    return recommendedPoses;
  }

}