// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/repository/tts_repository.dart';

import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/services/utils.dart';


class ErrorDisplayRepository {

  // static const coachAdvices = [
  //   "Perform the exercise slowly for better results",
  // ];


  Map<int,int> calculateReportErrors(Map<int, AngleResult> angleResults, Map<int, int> prevErrors,
      DateTime frameStart, {required bool isSpeech}) {

    Map<int,int> errors = prevErrors;
    final frameTimeMillis = DateTime.now().difference(frameStart).inMilliseconds;

    angleResults.forEach((index, angleResult) {
      if(angleResult.isError) errors[index] = errors[index]! + frameTimeMillis;

      else {
        if(isSpeech) errors[index] = 0;
      }
    });

    return errors;
  }


  DateTime displayReportErrors(Map<int, int> reportErrors, DateTime lastSpeak) {
    List<String> errorAngles = [];
    const anglesNames = ExerciseConsts.angelNames;

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {

      reportErrors.forEach((index, millis) {
        if(millis/1000 > ExerciseConsts.errorDurationForSpeech)
          errorAngles.add(anglesNames[index]!);
      });

      if (errorAngles.length == 1) {
        final errorString = "Please adjust your ${errorAngles[0]}";
         TtsRepository.speak(errorString);
        return DateTime.now();
      }

      //TODO: Display error

      else if (errorAngles.length > 1) {
        final errorString = "Please adjust the following body parts: ${errorAngles.join(", ")}";
         TtsRepository.speak(errorString);
        return DateTime.now();
      }

      //TODO: Display errors

      return lastSpeak;
    }

    return lastSpeak;
  }

}