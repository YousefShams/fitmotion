// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';

import 'package:onboarding/repository/tts_repository.dart';

import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';
import '../shared/services/utils.dart';


class ErrorDisplayRepository {

  // static const coachAdvices = [
  //   "Perform the exercise slowly for better results",
  // ];

  static const cheeringStrings = ["Good work", "Keep up", "You are doing a great job",
    "Impressive", "You rock",  "Awesome", "You rock!" ];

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


  Future<DateTime> displayReportErrors(Map<int, int> reportErrors, DateTime lastSpeak) async {
    List<String> errorAngles = [];
    const anglesNames = ExerciseConsts.angelNames;

    print(lastSpeak.toString());
    print(DateTime.now());
    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {


      bool allRight = true;

      reportErrors.forEach((index, millis) {
        if(millis/1000 > ExerciseConsts.errorDurationForSpeech)
          errorAngles.add(anglesNames[index]!);
        if(millis>0) allRight = false;
      });

      if(errorAngles.length == 1) {
        final errorString = "Please adjust your ${errorAngles[0]}";
        await TtsRepository.speak(errorString);
        return DateTime.now();
      }

      else if(errorAngles.length > 1) {
        final errorString = "Please adjust the following body parts: ${errorAngles.join(", ")}";
        await TtsRepository.speak(errorString);
        return DateTime.now();
      }

      if(allRight) {
        final cheeringString = cheeringStrings[Random().nextInt(cheeringStrings.length-1)];
        await TtsRepository.speak(cheeringString);
        return DateTime.now();
      }

      return lastSpeak;
    }

    return lastSpeak;
  }

}