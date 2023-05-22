// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/enums/activity_type_enum.dart';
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
      }
      else {
        if(isSpeech) errors[index] = 0;
      }
    });

    return errors;
  }


  Future<bool> speakExerciseErrors(Map<int, int> anglesErrorTimes, DateTime lastSpeak,
      Map<int, AngleResult> angleResults, ActivityType exerciseType) async {

    if(angleResults.isEmpty) return false;

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {


      final index = getHighestErrorIndex(anglesErrorTimes);
      final errorDurationForSpeech = exerciseType == ActivityType.yoga ? ExerciseConsts.errorDurationForSpeech:0;

      if(angleResults[index] != null && angleResults[index]?.correctionString !=null &&
          anglesErrorTimes[index]!/1000 >= errorDurationForSpeech) {

        await TtsRepository.speak(angleResults[index]!.correctionString!);
        return true;
      }

      // else if(anglesErrorStrings.length > 1) {
      //   final errorString = "Please adjust the following body parts: ${anglesErrorStrings.join(", ")}";
      //   await TtsRepository.speak(errorString);
      //   return DateTime.now();
      // }

      return false;
    }

    return false;
  }


  Future<DateTime> speakVisibilityError(bool side, lastSpeak, bool inFrame) async {

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {
      final String text;

      if(!inFrame) {
        text = "Please position yourself so your whole body is visible to the camera";
        await TtsRepository.speak(text);
      }

      else {
        text = side ? "the side of your body" : "your body";
        await TtsRepository.speak("Please rotate yourself, so $text is facing the camera");
      }

      return DateTime.now();
    }

    return lastSpeak;
  }

  // String getErrorString(Map<int,SpeechErrorResult> errorAngles, Map<int, int> anglesErrorTimes) {
  //
  //   final correctionString = errorAngles[index]!.shouldWiden ? "widen" : "tighten";
  //   final correctionDirString = errorAngles[index]!.otherDirection ? "at the opposite direction" : "";
  //   return "Please $correctionString your ${errorAngles[index]!.partName} angle $correctionDirString";
  // }

  int getHighestErrorIndex(Map<int,int> reportErrors) {
    int index = 0;
    int highestValue = 0;

    for (var e in reportErrors.entries) {
      if(e.value > highestValue) {
        highestValue = e.value;
        index = e.key;
      }
    }
    return index;
  }
}