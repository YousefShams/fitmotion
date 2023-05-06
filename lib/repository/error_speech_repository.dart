// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/repository/tts_repository.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';


class ErrorSpeechRepository {


  Map<int,int> calculateReportErrors(Map<int, AngleResult> angleResults,
      Map<int, int> prevErrors, DateTime frameStart, {required bool isSpeech}) {

    Map<int,int> errors = prevErrors;
    final frameTimeMillis = DateTime.now().difference(frameStart).inMilliseconds;

    angleResults.forEach((index, angleResult) {
      if(angleResult.isError && angleResult.accuracyPercentage != null) {
        errors[index] = errors[index]! + frameTimeMillis;
      } else {
        if(isSpeech) errors[index] = 0;
      }
    });

    return errors;
  }


  Future<DateTime> displayReportErrors(Map<int, int> reportErrors, DateTime lastSpeak, bool isEmptyResults) async {
    List<String> errorAngles = [];
    const anglesNames = ExerciseConsts.angelNames;

    if(isEmptyResults) return lastSpeak;

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {

      reportErrors.forEach((index, millis) {
        if(millis/1000 > ExerciseConsts.errorDurationForSpeech)
          errorAngles.add(anglesNames[index]!);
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

      return lastSpeak;
    }

    return lastSpeak;
  }

  Future<DateTime> speakOrientationError(bool side, lastSpeak) async {
    final text = side ? "the side of your body" : "your body";

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {
      await TtsRepository.speak("Please rotate yourself, so that $text is facing the camera");
      return DateTime.now();
    }
    return lastSpeak;
  }
}