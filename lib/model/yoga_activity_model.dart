import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/base_exercise_calculator_repository.dart';
import 'package:onboarding/repository/yoga_calculator_repository.dart';
import 'activity_categories_enum.dart';
import 'activity_direction_enum.dart';
import 'angle_model.dart';

class YogaActivity extends Activity {

  final Map<int, Angle> angles;

  YogaActivity(this.angles, {required String name, required int difficulty,
    required int time, required String description, required String benefits,
    required DirectionType directionType, required String imageUrl,
    required double calories, required bool side,
    required List<ActivityCategory> categories})

      : super(name : name, difficulty: difficulty, benefits: benefits,
      length: time, description: description, imageUrl: imageUrl,  directionType: directionType,
      calories : calories, time: time, side : side, categories : categories , type: "yoga" );

  @override
  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "benefits" : benefits,
      "imageUrl": imageUrl,
      "time" : time,
      "side": side,
      "directionType" : directionType,
      "calories" : calories,
      "categories": categories,
      "angles": angles.map((index, angle) => MapEntry(index, angle.toDatabase())),
      //"hAngles": hAngles
    };
  }

  factory YogaActivity.fromDatabase(json) {
    return YogaActivity(
      Map<int,Angle>.from(json["angles"].map((index, angle) => MapEntry(index, Angle.fromDatabase(angle)))),
      name: json["name"], difficulty:json["difficulty"], description: json["description"],
      benefits: json["benefits"], imageUrl: json["imageUrl"], calories : json["calories"],
      time: json["time"], side: json["side"], directionType: json["directionType"],
      categories: json["categories"]
    );
  }
  
  

  @override
  BaseExerciseExerciseRepository getCalculator() {
    return YogaExerciseRepository(angles, directionType, side);
  }

}