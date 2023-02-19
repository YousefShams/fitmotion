import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'activity_type_enum.dart';
import 'angle_result_model.dart';

abstract class Activity {

  final String name;
  final int difficulty;
  final String description;
  final String benefits;
  final String imageUrl;
  final int calories;
  final int time;
  final bool side;
  final int length;
  final String type;


  Activity({required this.name, required this.difficulty, required this.description,
    required this.benefits, required this.imageUrl, required this.calories,
    required this.time, required this.length, required this.type, required this.side});

  Map toDatabase ();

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


  Map<int, AngleResult> processUserAngles(userAngles);

  ActivityType getType();


}