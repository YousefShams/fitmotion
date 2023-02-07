
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;
  double direction;

  Angle(this.index, this.value, this.direction) {
    name = ExerciseConsts.angelNames[index]!;
  }

}