import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';


abstract class BaseExerciseCalculatorRepository {

  Map<int, AngleResult> getResults(Map<int, Angle> userAngles, directionType);

  Map<int, AngleResult> calculateAllAnglesResult(userAngles, Map<int,Angle?> startAngles, {endAngles});

  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd});

  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults, Map<int,bool> mirror, bool? shouldMirror);

  double calculateCurrentScore(Map<int, AngleResult> angleResults, DateTime frameStartTime, currStatus);

  Map<int,bool> isMirrored();

  ActivityType getType();

  ActivityStatus getInitialStatus();
}