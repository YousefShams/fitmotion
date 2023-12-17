import 'package:fitmotion/model/exercise_frame_result.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';
import 'calculator_repository.dart';


abstract class BaseExerciseCalculatorRepository {

  ExerciseFrameResult getResults(Map<int, Angle> userAngles, bool isCorrectDirection,
      ActivityStatus status, bool isUserSideInversed);

  Map<int, AngleResult> calculateAllAnglesResult(userAngles,
      Map<int,Angle?> startAngles, {endAngles});

  AngleResult calculateExerciseAngleResult(Angle userAngle, Angle? startAngle, {fitnessEnd});

  Map<int, AngleResult> purifyResults(Map<int, AngleResult> angleResults,
      Map<int,bool> mirror, bool? isCurrentSideRight,
      Map<int,bool> shouldMirrorResults);

  Map<int,AngleResult> purifyBodySides(bool side, bool isUserSideInversed,
      Map<int,Angle> userAngles, Map<int,Angle?> startAngles,
      Map<int,AngleResult> result, {Map<int,Angle?>? endAngles}) {

    final isError = result.values.any((angleResult) => angleResult.isError);
    if(side && isError) {
      final isMirrorExercise = isMirrored().values.every((isMirror) => isMirror);
      if(!isMirrorExercise) {

        final startBodyInvertedAngles = CalculatorRepository.calculateBodyInvertedAngles(startAngles);
        final endBodyInvertedAngles = endAngles==null ? null
            : CalculatorRepository.calculateBodyInvertedAngles(endAngles);

        final bodyInversedResults = calculateAllAnglesResult(userAngles,
            startBodyInvertedAngles, endAngles: endBodyInvertedAngles);
        final bodyInvertedAccuracy = bodyInversedResults.values.fold(
            0.0, (prev, curr) => ((!curr.isError) ? 1 : 0) + prev );
        final normalAccuracy = result.values.fold(0.0,
                (prev, curr) => ((!curr.isError) ? 1 : 0) + prev );
        if(bodyInvertedAccuracy > normalAccuracy) return bodyInversedResults;
      }
    }
    return result;
  }

  double calculateCurrentScore(Map<int, AngleResult> angleResults,
      DateTime frameStartTime, currStatus);

  Map<int,bool> isMirrored();

  ActivityType getType();

  ActivityStatus getInitialStatus();

  Map<int,double> getAnglesCloseToEndPercentages(Map<int,Angle> userAngles,
      Map<int, AngleResult> angleResults, bool isUserInversed);

  double getDestinationDirection(Map<int,Angle> userAngles, ActivityStatus status);
}