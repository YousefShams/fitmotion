import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/repository/yoga_calculator_repository.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import '../shared/enums/activity_categories_enum.dart';
import '../shared/enums/activity_direction_enum.dart';
import '../shared/enums/user_goals_enum.dart';
import 'angle_model.dart';

class YogaActivity extends Activity {

  final Map<int, Angle?> angles;

  YogaActivity(this.angles, {required String name, required int difficulty,
    required int time, required String description, required String benefits,
    required DirectionType directionType, required String imageUrl,
    required double met, required bool side, required List<UserGoal> achievedGoals,
    required List<ActivityCategory> categories, required bool? isSideRight,
    required List<double> directionVal, bool? mirror, String? tutorialId,})

      : super(name : name, difficulty: difficulty, benefits: benefits,
      length: time, description: description, imageUrl: imageUrl,  directionType: directionType,
      met : met, time: time, side : side, categories : categories , directionVal: directionVal,
      achievedGoals : achievedGoals, type: "yoga", mirror: mirror,
      calculator: YogaExerciseRepository(angles, directionType, side,directionVal),
      tutorialId:tutorialId, isSideRight: isSideRight
    );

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
      "met" : met,
      "categories": categories.map((e) => e.name).toList(),
      "tutorialId": tutorialId,
      "mirror": mirror,
      "angles": angles.map((index, angle) => MapEntry(index, (angle==null) ? null : angle.toDatabase())),
      "achievedGoals" : achievedGoals.map((e) => e.name).toList(),
      "isSideRight" : isSideRight,
      "directionVal" : directionVal,
    };
  }

  factory YogaActivity.fromDatabase(json) {
    return YogaActivity(
      Map<int,Angle?>.from(json["angles"].map((index, angle) => MapEntry(index, (angle==null) ? null : Angle.fromDatabase(angle)))),
      name: json["name"], difficulty:json["difficulty"], description: json["description"],
      benefits: json["benefits"], imageUrl: json["imageUrl"], met : json["met"],
      time: json["time"], side: json["side"], directionType: json["directionType"],
      categories: json["categories"], mirror: json["mirror"],
      tutorialId : json["tutorialId"],
      achievedGoals: json["achievedGoals"],
      isSideRight: json["isSideRight"],
      directionVal: (json["directionVal"] as List).map((e) => (e as num).toDouble()).toList()

    );
  }

  @override
  void setLength(int newLength) {
    length = newLength;
    time = newLength;
  }

  @override
  double get errorDurationForSpeech => ExerciseConsts.errorDurationForYogaSpeech;

  @override
  Activity copy() {
    return YogaActivity(angles, name: name, difficulty: difficulty,
      time: time, description: description, benefits: benefits,
      directionType: directionType, imageUrl: imageUrl, met: met,
      side: side, achievedGoals: achievedGoals, categories: categories,
      isSideRight: isSideRight, tutorialId: tutorialId, mirror: mirror,
      directionVal: directionVal
    );
  }
}