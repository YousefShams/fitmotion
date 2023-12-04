
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;
  double predAccuracy;

  Angle(this.index, this.value, {this.predAccuracy = 100}) {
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

  Angle copyWith({double? newValue, double? newPredAcc}) =>
      Angle(index, newValue ?? value, predAccuracy : newPredAcc ?? predAccuracy);
}