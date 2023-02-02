
import 'package:onboarding/shared/constants/exercise_constants.dart';

class Angle {

  late String name;
  int index;
  double value;

  Angle(this.index, this.value) {
    name = ExerciseConsts.angelNames[index]!;
  }



}