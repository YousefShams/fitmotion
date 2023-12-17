import 'package:fitmotion/repository/fitness_calculator_repository.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/user_goals_enum.dart';
import '../shared/enums/activity_categories_enum.dart';
import '../shared/enums/activity_direction_enum.dart';
import 'activity_model.dart';
import 'angle_model.dart';


class FitnessActivity extends Activity {

  final Map<int, Angle?> startAngles;
  final Map<int, Angle?> endAngles;


  FitnessActivity({required this.startAngles, required this.endAngles,
    required int length,
    required String name, required int difficulty, required String description,
    required DirectionType directionType, required String benefits,
    required String imageUrl, required double met, required bool side,
    required List<UserGoal> achievedGoals, required List<ActivityCategory> categories,
    required bool? isSideRight, required List<double> directionVal,
    bool? mirror, String? tutorialId})

      : super(name : name, difficulty: difficulty, benefits: benefits, side: side,
      description: description, imageUrl: imageUrl, type: "fitness", length: length,
      met: met, time: ExerciseConsts.secondsPerFitnessMove*length,
      directionType: directionType, achievedGoals : achievedGoals,
      categories : categories, directionVal: directionVal, mirror: mirror,
      tutorialId: tutorialId, calculator: FitnessExerciseRepository(startAngles,
          endAngles, directionType, side, directionVal),
      isSideRight: isSideRight
    );


  @override
  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "length" : length,
      "benefits" : benefits,
      "imageUrl": imageUrl,
      "met" : met,
      "categories": categories.map((e) => e.name).toList(),
      "side": side,
      "tutorialId": tutorialId,
      "mirror": mirror,
      "directionType" : directionType,
      "startAngles": startAngles.map((index, angle) => MapEntry(index, (angle==null) ? null : angle.toDatabase())),
      "endAngles": endAngles.map((index, angle) => MapEntry(index, (angle==null) ? null : angle.toDatabase())),
      "achievedGoals" : achievedGoals.map((e) => e.name).toList(),
      "isSideRight" : isSideRight,
      "directionVal" : directionVal,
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
      benefits: json["benefits"], imageUrl: json["imageUrl"], met: json["met"],
      categories: json["categories"], mirror: json["mirror"],
      tutorialId : json["tutorialId"], achievedGoals: json["achievedGoals"],
      isSideRight: json["isSideRight"],
      directionVal: (json["directionVal"] as List).map((e) => (e as num).toDouble()).toList()

    );
  }

  @override
  void setLength(int newLength) {
    length = newLength;
    time = newLength * ExerciseConsts.secondsPerFitnessMove;
  }

  @override
  double get errorDurationForSpeech => ExerciseConsts.errorDurationForFitnessSpeech;

  @override
  Activity copy() {
    return FitnessActivity(startAngles: startAngles, endAngles: endAngles,
        length: length, name: name, difficulty: difficulty,
        description: description, directionType: directionType,
        benefits: benefits, imageUrl: imageUrl, met: met, side: side,
        achievedGoals: achievedGoals, categories: categories,
        isSideRight: isSideRight, tutorialId: tutorialId, mirror: mirror,
        directionVal: directionVal
    );
  }
  

}