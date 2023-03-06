
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;
  double accuracy;

  Angle(this.index, this.value, {this.accuracy = 100}) {
    name = ExerciseConsts.angelNames[index].toString();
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