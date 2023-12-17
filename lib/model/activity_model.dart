// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import '../repository/base_exercise_calculator_repository.dart';
import '../shared/enums/activity_categories_enum.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/user_goals_enum.dart';

abstract class Activity {

  final String name;
  final int difficulty;
  final String description;
  final String benefits;
  final String imageUrl;
  double met;
  int time;
  final bool side;
  int length;
  final String type;
  final BaseExerciseCalculatorRepository calculator;
  final DirectionType directionType;
  final List<ActivityCategory> categories;
  final List<UserGoal> achievedGoals;
  final List<double> directionVal;
  final String? tutorialId;
  final bool? mirror;
  final bool? isSideRight;

  Activity({required this.calculator, required this.name, required this.difficulty, required this.description,
    required this.benefits, required this.imageUrl, required this.met, required this.directionType,
    required this.time, required this.achievedGoals, required this.length, required this.type,
    required this.side, required this.categories, required this.directionVal,
    this.mirror, this.tutorialId, this.isSideRight});


  Map toDatabase ();

  void setLength(int newLength);

  Activity copy();

  Color getDifficultyColor() {
    if(difficulty == 3) return Colors.redAccent;
    else if(difficulty ==2) return Colors.orange[400]!;
    else return AppStyles.primaryColor;
  }

  String getMainCategory() {
    final isLower = categories.contains(ActivityCategory.lowerBody);
    final isUpper = categories.contains(ActivityCategory.upperBody);
    if(isLower && isUpper) {
      return "Full body";
    } else if(isUpper) {
      return "Upper body";
    } else if(isLower) {
      return "Lower body";
    }
    return "Full body";
  }

  double get errorDurationForSpeech;

}