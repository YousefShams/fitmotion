
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;
  double direction;

  Angle(this.index, this.value, this.direction) {
    name = ExerciseConsts.angelNames[index]!;
  }

  // Map<String,dynamic> toDatabase() {
  //   return {
  //     "name":name,
  //     "index": index,
  //     "value": value,
  //     "direction":direction
  //   };
  // }
  //
  // factory Angle.fromDatabase(json) {
  //   return Angle(json["index"], json["value"], json["direction"]);
  // }

}