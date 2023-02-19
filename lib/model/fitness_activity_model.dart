import 'package:onboarding/model/activity_type_enum.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'activity_model.dart';
import 'angle_model.dart';
import 'angle_result_model.dart';

class FitnessActivity extends Activity {

  final Map<int, Angle> startAngles;
  final Map<int, Angle> endAngles;


  FitnessActivity({required this.startAngles, required this.endAngles, required int length,
    required String name, required int difficulty, required String description,
    required String benefits, required String imageUrl, required int calories, required bool side})

      : super(name : name, difficulty: difficulty, benefits: benefits, side: side,
      description: description, imageUrl: imageUrl, type: "fitness", length: length,
      calories: calories, time: ExerciseConsts.secondsPerFitnessMove*length,);


  @override
  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "length" : length,
      "benefits" : benefits,
      "imageUrl": imageUrl,
      "calories" : calories,
      "side": side,
      "startAngles": startAngles.map((index, angle) => MapEntry(index, angle.toDatabase())),
      "endAngles": endAngles.map((index, angle) => MapEntry(index, angle.toDatabase())),
      //"hAngles": hAngles
    };
  }

  factory FitnessActivity.fromDatabase(json) {
    return FitnessActivity(
      startAngles :Map<int,Angle>.from(
        json["startAngles"].map((index, angle) => MapEntry(index, Angle.fromDatabase(angle)))
      ),
      endAngles : Map<int,Angle>.from(
          json["endAngles"].map((index, angle) => MapEntry(index, Angle.fromDatabase(angle)))
      ),
      length : json["length"], side: json["side"],
      name: json["name"], difficulty:json["difficulty"], description: json["description"],
      benefits: json["benefits"], imageUrl: json["imageUrl"], calories: json["calories"]
    );
  }


  @override
  Map<int, AngleResult> processUserAngles(userAngles) {
    return {};
  }

  @override
  ActivityType getType() {
    return ActivityType.fitness;
  }

}