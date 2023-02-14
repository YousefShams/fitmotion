import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'angle_model.dart';

class Activity {

  final String name;
  final int difficulty;
  final String description;
  final String benefits;
  final String imageUrl;
  final Map<int, Angle> angles;


  Activity(this.name, this.difficulty, this.description, this.benefits, this.imageUrl, this.angles,);

  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "benefits" : benefits,
      "imageUrl": imageUrl,
      "angles": angles.map((index, angle) => MapEntry(index, angle.toDatabase())),
      //"hAngles": hAngles
    };
  }

  factory Activity.fromDatabase(json) {
    return Activity(
      json["name"], json["difficulty"], json["description"], json["benefits"], json["imageUrl"],
      Map<int,Angle>.from(json["angles"].map((index, angle) => MapEntry(index, Angle.fromDatabase(angle)))),
    );
  }

  int getCalories() {
    return ExerciseConsts.averageYogaCaloriesPer30Secs*difficulty;
  }

  Color getDifficultyColor() {
    if(difficulty == 1) {
      return AppStyles.primaryColor;
    }
    else if(difficulty == 2) {
      return Colors.deepOrangeAccent.withOpacity(0.7);
    }
    else {
      return Colors.redAccent;
    }
  }

}