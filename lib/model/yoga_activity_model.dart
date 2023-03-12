import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/yoga_calculator_repository.dart';
import 'activity_direction_type.dart';
import 'activity_status_enum.dart';
import 'activity_type_enum.dart';
import 'angle_model.dart';
import 'angle_result_model.dart';

class YogaActivity extends Activity {

  final Map<int, Angle> angles;

  YogaActivity(this.angles, {required String name, required int difficulty,
    required int time, required String description, required String benefits,
    required DirectionType directionType, required String imageUrl,
    required int calories, required bool side})

      : super(name : name, difficulty: difficulty, benefits: benefits,
      length: time, description: description, imageUrl: imageUrl,  directionType: directionType,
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
      "directionType" : directionType,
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
      time: json["time"], side: json["side"], directionType: json["directionType"],
    );
  }



  @override
  Map<int, AngleResult> processUserAngles(userAngles, poseDirectionType, userDirectionType) {
    return YogaCalculatorRepository.processUserAngles(userAngles, angles, poseDirectionType, userDirectionType);
  }


  @override
  ActivityType getType() {
    return ActivityType.yoga;
  }

  @override
  double calculateScore(Map<int, AngleResult> angleResults, DateTime startTime, status) {
    return YogaCalculatorRepository.calculateCurrentScore(angleResults, startTime);
  }

  @override
  ActivityStatus getInitialStatus() {
    return ActivityStatus.poseFailed;
  }

  @override
  bool isMirrored() {
    return CalculatorRepository.checkIfSideMirrored(angles, side);
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    return YogaCalculatorRepository.purifyResults(angleResults, mirror, type);
  }

}