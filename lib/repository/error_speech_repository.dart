// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/enums/activity_type_enum.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';



class ErrorSpeechRepository {


  Future<bool> speakExerciseErrors(Map<int, int> anglesErrorTimes, DateTime lastSpeak,
      Map<int, AngleResult> angleResults, ActivityType exerciseType) async {

    bool hasSpoken = false;
    if(angleResults.isEmpty) return hasSpoken;

    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {

      final errorDurationForSpeech = (exerciseType == ActivityType.yoga )
          ? ExerciseConsts.errorDurationForYogaSpeech
          : ExerciseConsts.errorDurationForFitnessSpeech;

      final index= CalculatorRepository.getHighestErrorIndex(anglesErrorTimes,
          errorDurationForSpeech);

      if(angleResults[index]!= null && angleResults[index]?.correctionString!=null
          && anglesErrorTimes[index]!/1000 >= errorDurationForSpeech) {

        await TtsRepository.speak(angleResults[index]!.correctionString!);
        hasSpoken = true;
      }
    }

    return hasSpoken;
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


}