import '../repository/base_exercise_calculator_repository.dart';
import 'activity_direction_enum.dart';


abstract class Activity {

  final String name;
  final int difficulty;
  final String description;
  final String benefits;
  final String imageUrl;
  final double calories;
  final int time;
  final bool side;
  final int length;
  final String type;
  final DirectionType directionType;


  Activity({required this.name, required this.difficulty, required this.description,
    required this.benefits, required this.imageUrl, required this.calories, required this.directionType,
    required this.time, required this.length, required this.type, required this.side});

  Map toDatabase ();

  
  BaseExerciseExerciseRepository getCalculator();
}