import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';

abstract class BaseExerciseExerciseRepository {
  
  


  Map<int, AngleResult> processUserAngles(userAngles, directionType);

  Map<int, AngleResult> calculateAllAnglesResult(userAngles, Map<int,Angle?> startAngles, {endAngles});

  AngleResult calculateAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd});

  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, mirror);

  double calculateCurrentScore(Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus);

  bool isMirrored();

  ActivityType getType();

  ActivityStatus getInitialStatus();
}