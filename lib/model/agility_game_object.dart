import 'dart:math';
import 'dart:ui';

import 'package:fitmotion/shared/constants/exercise_constants.dart';

class AgilityGameObject {

  final Offset offset;
  late final DateTime _startTime;
  late final String id;
  int get secondsRemaining => ExerciseConsts.agilityObjectTimeOutSecs - (DateTime.now().difference(_startTime).inSeconds);
  double get percentage => max(0, secondsRemaining / ExerciseConsts.agilityObjectTimeOutSecs);

  AgilityGameObject(this.offset) {
    _startTime = DateTime.now();
    id = "${DateTime.now().millisecondsSinceEpoch}${offset.dx}${offset.dy}";
  }
}