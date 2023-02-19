import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/yoga_calculator_repository.dart';
import 'activity_type_enum.dart';
import 'angle_model.dart';
import 'angle_result_model.dart';

class YogaActivity extends Activity {

  final Map<int, Angle> angles;

  YogaActivity(this.angles, {required String name, required int difficulty,
    required int time, required String description, required String benefits,
    required String imageUrl, required int calories, required bool side})

      : super(name : name, difficulty: difficulty, benefits: benefits,
      length: time, description: description, imageUrl: imageUrl,
      calories : calories, time: time, side : side, type: "yoga" );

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
      "calories" : calories,
      "angles": angles.map((index, angle) => MapEntry(index, angle.toDatabase())),
      //"hAngles": hAngles
    };
  }

  factory YogaActivity.fromDatabase(json) {
    return YogaActivity(
      Map<int,Angle>.from(json["angles"].map((index, angle) => MapEntry(index, Angle.fromDatabase(angle)))),
      name: json["name"], difficulty:json["difficulty"], description: json["description"],
      benefits: json["benefits"], imageUrl: json["imageUrl"], calories : json["calories"],
      time: json["time"], side: json["side"],
    );
  }



  @override
  Map<int, AngleResult> processUserAngles(userAngles) {
    return YogaCalculatorRepository.processUserAngles(userAngles, angles);
  }


  @override
  ActivityType getType() {
    return ActivityType.yoga;
  }

}