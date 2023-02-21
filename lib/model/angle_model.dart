
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;

  Angle(this.index, this.value) {
    name = ExerciseConsts.angelNames[index]!;
  }

  Map<String,dynamic> toDatabase() {
    return {
      "name":name,
      "index": index,
      "value": value,
    };
  }
  //
  factory Angle.fromDatabase(json) {
    return Angle(json["index"], json["value"]);
  }

}