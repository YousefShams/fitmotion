import 'package:onboarding/model/activity_direction_type.dart';
import 'package:onboarding/model/activity_type_enum.dart';
import 'package:onboarding/repository/fitness_calculator_repository.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../repository/calculator_repository.dart';
import 'activity_model.dart';
import 'activity_status_enum.dart';
import 'angle_model.dart';
import 'angle_result_model.dart';

class FitnessActivity extends Activity {

  final Map<int, Angle?> startAngles;
  final Map<int, Angle?> endAngles;


  FitnessActivity({required this.startAngles, required this.endAngles, required int length,
    required String name, required int difficulty, required String description,
    required DirectionType directionType, required String benefits,
    required String imageUrl, required int calories, required bool side})

      : super(name : name, difficulty: difficulty, benefits: benefits, side: side,
      description: description, imageUrl: imageUrl, type: "fitness", length: length,
      calories: calories, time: ExerciseConsts.secondsPerFitnessMove*length,
      directionType: directionType);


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
      "directionType" : directionType,
      "startAngles": startAngles.map((index, angle) => MapEntry(index, (angle==null) ? null : angle.toDatabase())),
      "endAngles": endAngles.map((index, angle) => MapEntry(index, (angle==null) ? null : angle.toDatabase())),
      //"hAngles": hAngles
    };
  }

  factory FitnessActivity.fromDatabase(json) {
    return FitnessActivity(
      startAngles :Map<int,Angle?>.from(
        json["startAngles"].map((index, angle) => MapEntry(index, (angle==null) ? null : Angle.fromDatabase(angle)))),
      endAngles : Map<int,Angle?>.from(
          json["endAngles"].map((index, angle) => MapEntry(index, (angle==null) ? null : Angle.fromDatabase(angle)))
      ),
      length : json["length"], side: json["side"], directionType: json["directionType"],
      name: json["name"], difficulty:json["difficulty"], description: json["description"],
      benefits: json["benefits"], imageUrl: json["imageUrl"], calories: json["calories"]
    );
  }


  @override
  Map<int, AngleResult> processUserAngles(userAngles, poseDirectionType, userDirectionType) {
    return FitnessCalculatorRepository.processUserAngles(userAngles, startAngles, endAngles, directionType, userDirectionType);
  }

  @override
  ActivityType getType() {
    return ActivityType.fitness;
  }

  @override
  double calculateScore(Map<int, AngleResult> angleResults, DateTime startTime, ActivityStatus status) {
    return FitnessCalculatorRepository.calculateCurrentScore(angleResults, status);
  }

  @override
  bool isMirrored() {
    return CalculatorRepository.checkIfSideMirrored(startAngles, side)
        && CalculatorRepository.checkIfSideMirrored(endAngles, side);
  }

  @override
  ActivityStatus getInitialStatus() {
    return ActivityStatus.outOfRange;
  }

  @override
  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror, ActivityType type) {
    return FitnessCalculatorRepository.purifyResults(angleResults, mirror, type);
  }
}