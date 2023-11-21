import 'angle_model.dart';
import 'angle_result_model.dart';

class ExerciseFrameResult {

  final Map<int, AngleResult> angleResults;
  final Map<int,Angle?> destinationAngles;
  final bool isInvertedAnglesSame;

  const ExerciseFrameResult(this.angleResults, this.destinationAngles,
    {this.isInvertedAnglesSame = false});
}