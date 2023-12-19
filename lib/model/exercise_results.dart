
import 'package:fitmotion/model/mirror_checker_info.dart';
import 'package:fitmotion/shared/enums/activity_status_enum.dart';
import 'package:flutter/widgets.dart';

import 'agility_game_object.dart';

class ExerciseResults {
  final MirrorCheckerInfo mirrorCheckerInfo;
  final List<double> accuracies;
  final Map<int,int> coachErrors;
  final Map<int,int> reportErrors;
  final ActivityStatus? prevDifferentStatus;
  final ActivityStatus currStatus;
  final double landmarkCorrectRotationAngle;
  final double prevCurrentScore;
  final double currentScore;
  final bool hasSpoke;
  final bool isCorrectDirection;
  final List<Widget> landmarksCircleWidgets;
  final List<Widget> landmarksLineWidgets;
  final List<AgilityGameObject> landmarksGameHitLandmarksOffsets;

  const ExerciseResults(
      this.mirrorCheckerInfo,
      this.accuracies,
      this.coachErrors,
      this.reportErrors,
      this.prevDifferentStatus,
      this.currStatus,
      this.landmarkCorrectRotationAngle,
      this.prevCurrentScore,
      this.currentScore,
      this.hasSpoke,
      this.isCorrectDirection,
      this.landmarksCircleWidgets, this.landmarksLineWidgets, this.landmarksGameHitLandmarksOffsets);
}