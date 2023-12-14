
// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:fitmotion/model/exercise_frame_result.dart';
import 'package:fitmotion/repository/calculator_repository.dart';
import '../model/activity_model.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/enums/activity_status_enum.dart';
import '../shared/enums/activity_type_enum.dart';

class StatusCalculatorRepository {

  ActivityStatus updateStatus(ExerciseFrameResult frameResults, Activity pose,
      ActivityStatus currentStatus, Map<int,int> speechErrors) {

    if(pose.calculator.getType() == ActivityType.yoga) {
      final accuracy = CalculatorRepository.calculateAccuracyPercentage(frameResults.angleResults) ?? 0;
      return accuracy < ExerciseConsts.yogaAccuracyThreshold ? ActivityStatus.poseFailed : ActivityStatus.poseSuccess;
    }

    else {
      bool outOfRange = false;
      bool inRange = false;
      bool inStart = false;
      bool inEnd = false;

      frameResults.angleResults.forEach((index, value) {
        if(value.status == ActivityStatus.outOfRange || value.status == ActivityStatus.poseFailed) {
          if(speechErrors[index]! > 1000) outOfRange = true;
          else inStart = true;
        }
        if(value.status == ActivityStatus.inRange) inRange = true;
        if(value.status == ActivityStatus.start) inStart = true;
        if(value.status == ActivityStatus.end) inEnd = true;
      });

      final ActivityStatus newStatus;
      if(outOfRange) newStatus= ActivityStatus.outOfRange;
      else if(inRange) newStatus= ActivityStatus.inRange;
      else if(inEnd && inStart) newStatus= ActivityStatus.inRange;
      else if(inEnd && !inStart) newStatus= ActivityStatus.end;
      else newStatus= ActivityStatus.start;

      if(currentStatus == ActivityStatus.start && newStatus == ActivityStatus.end)
        return ActivityStatus.end; // to start

      else if(newStatus == ActivityStatus.start)
        return ActivityStatus.start; // to end

      else if(currentStatus == ActivityStatus.end && newStatus == ActivityStatus.inRange)
        return ActivityStatus.inRangeEnd; // to start

      else if(currentStatus == ActivityStatus.inRangeStart  && newStatus == ActivityStatus.inRange)
        return ActivityStatus.inRangeStart;

      else if(currentStatus == ActivityStatus.inRangeEnd  && newStatus == ActivityStatus.inRange)
        return ActivityStatus.inRangeEnd;

      else if(currentStatus == ActivityStatus.inRangeStart && newStatus == ActivityStatus.end)
        return ActivityStatus.end;

      else if(currentStatus == ActivityStatus.start && newStatus == ActivityStatus.inRange)
        return ActivityStatus.inRangeStart; //to end

      else
        return ActivityStatus.outOfRange; // to start
    }
  }



}