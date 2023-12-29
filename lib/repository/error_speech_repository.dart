// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:fitmotion/model/correction_text.dart';
import 'package:fitmotion/model/visibility_error.dart';
import 'package:fitmotion/repository/calculator_repository.dart';
import 'package:fitmotion/repository/tts_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../model/angle_result_model.dart';
import '../shared/constants/exercise_constants.dart';



class ErrorSpeechRepository {

  DateTime lastMessage = DateTime(2000);

  Future<bool> speakExerciseErrors(Map<int, int> anglesErrorTimes, DateTime lastSpeak,
      Map<int, AngleResult> angleResults, ActivityType exerciseType,
      Map<int,bool> mirrors, bool isNotInLast5) async {

    bool hasSpoken = false;
    if(angleResults.isEmpty) return hasSpoken;

    if(isNotInLast5) {
      if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {

        final errorDurationForSpeech = (exerciseType == ActivityType.yoga )
            ? ExerciseConsts.errorDurationForYogaSpeech
            : ExerciseConsts.errorDurationForFitnessSpeech;

        final index= CalculatorRepository.getHighestErrorIndex(anglesErrorTimes,
            errorDurationForSpeech);

        if(angleResults[index]!= null && angleResults[index]?.correctionText!=null
            && anglesErrorTimes[index]!/1000 >= errorDurationForSpeech) {

          final mirrorIndex = _getMirrorErrorIndex(index, mirrors, angleResults);

          final correction = _formatCorrectionText(angleResults[index]!.correctionText!,
              angleResults[index]!.name, mirrorIndex);

          await TtsRepository.speak(correction);
          hasSpoken = true;
        }
      }
    }

    return hasSpoken;
  }


  Future<VisibilityError> speakVisibilityError(bool side, lastSpeak, bool inFrame,
      bool isOrientationMatch, bool notInLast5, ActivityType type, int inFrameErrorTimes) async {

    DateTime newLastSpeak = lastSpeak;
    int newInFrameErrors = inFrameErrorTimes;

    if(DateTime.now().difference(lastSpeak).inSeconds >
        ExerciseConsts.speakEverySeconds && (notInLast5||type==ActivityType.fitness)) {
      final String text;

      if(!inFrame) {
        text = "Please position yourself so your whole body is visible to the camera";
        if(inFrameErrorTimes < 3) {
          await TtsRepository.speak(text);
          newInFrameErrors++;
          newLastSpeak = DateTime.now();
        } else {
          if(DateTime.now().difference(lastMessage).inSeconds>ExerciseConsts.speakEverySeconds){
            Utils.showToastMessage(text, isToast: true, long: true);
            lastMessage = DateTime.now();
          }
        }
      }

      else if(!isOrientationMatch) {
        text = side ? "the side of your body" : "your body";
        await TtsRepository.speak("Please rotate yourself, so $text is facing the camera");
        newLastSpeak = DateTime.now();
      }
    }

    return VisibilityError(newInFrameErrors, newLastSpeak);
  }

  String _formatCorrectionText(CorrectionText correctionText, String angleName, int? mirrorIndex) {

    if(correctionText.isValidBodyDirection) {
      final pronoun = (mirrorIndex!=null) ? "they" : "it";
      final verb = (mirrorIndex!=null) ? "are" : "is";
      final angleNames = (mirrorIndex!=null)
          ? "$angleName and ${ExerciseConsts.angelNames[mirrorIndex]} angles"
          : "$angleName angle";

      if(correctionText.isYoga) {
        return "Please ${AppStrings.correctionTypeStrings[correctionText.correctionType]}"
            " your $angleNames ${AppStrings.correctionDirStrings[correctionText.partDirection]}"
            " so $pronoun $verb ${AppStrings.correctionRangeStrings[correctionText.correctionRange]}";
      }
      else {
        return "$angleNames $verb ${AppStrings.correctionTypeStrings[correctionText.correctionType]} much more than the ${AppStrings.correctionFitnessExceedStrings[correctionText.isFitnessExceedStart]} angle";
      }
    }

    else {
      return "Please adjust the direction of your body";
    }
  }

  int? _getMirrorErrorIndex(int angleIndex, Map<int,bool> mirrors,
      Map<int, AngleResult> angleResults) {

    int mirrorIndex = (angleIndex % 2 == 0) ? angleIndex-1 : angleIndex+1;
    bool hasMirror = mirrors[angleIndex]! && mirrors[mirrorIndex]!;
    bool hasError = angleResults[mirrorIndex]?.isError ?? true;
    return hasMirror && hasError ? mirrorIndex : null;
  }
}