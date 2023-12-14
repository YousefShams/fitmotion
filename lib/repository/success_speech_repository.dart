// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:math';
import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/repository/tts_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/enums/exercise_mode.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import 'package:fitmotion/shared/services/exercise_variables.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../shared/constants/exercise_constants.dart';

class SuccessSpeechRepository {

  final audio = AudioService();
  bool wasLastSpeakCheer = false;
  //final wooAudioPaths = [AssetsData.heyWooAudio, AssetsData.wooAudio];

  Future<DateTime> speakCheers(DateTime lastSpeak, double prevCounter,
      double currCounter, bool notInLast5, Activity exercise, int timesRemaining) async {

    if(currCounter >= prevCounter+ExerciseConsts.fitnessScoreAddFactor) {
      audio.play(AssetsData.positiveAudio, volume: 0.6);
    }

    final type = exercise.calculator.getType();
    if(canSpeak(lastSpeak) && (notInLast5 || type == ActivityType.fitness)) {
      if(currCounter > prevCounter) {
        final String cheeringString;

        if(wasLastSpeakCheer && ExerciseVariables.exerciseMode!= ExerciseMode.practice) {
          final durationStr = Utils.getExerciseLengthTtsString(type, timesRemaining);
          cheeringString = "$durationStr remaining";
          wasLastSpeakCheer = false;
        }
        else {
          cheeringString = AppStrings.cheeringStrings[Random().nextInt(
              AppStrings.cheeringStrings.length)];
          wasLastSpeakCheer = true;
        }
        //final wooPath = wooAudioPaths[ Random().nextInt(wooAudioPaths.length) ];
        //final shouldTts = Random().nextInt(2) == 0 ? true : false;

        await TtsRepository.speak(cheeringString);
        //if(shouldTts) await TtsRepository.speak(cheeringString);
        //else audio.play(wooPath);

        return DateTime.now();
      }
    }
    return lastSpeak;
  }

  Future<DateTime> speakLast5Count(int prevCounter, int currCounter,
      int counterLength, DateTime lastSpeak) async {

    if(currCounter > prevCounter) {
      final timesRemaining = counterLength - currCounter;
      if(timesRemaining<=5 && timesRemaining>0 && timesRemaining!=counterLength) {
        await TtsRepository.speak("$timesRemaining");
        return  DateTime.now();
      }
    }
    return lastSpeak;
  }

  Future speakAtExerciseDone(bool isSuccess) async {
    final randomEndCheerIndex = Random().nextInt(AppStrings.endCheeringStrings.length);
    final successString = AppStrings.endCheeringStrings[randomEndCheerIndex];
    const failureString = AppStrings.endFailureString;
    final text = isSuccess ? successString : failureString;
    await TtsRepository.speak(text);
    await Future.delayed(const Duration(seconds: 5));
  }

  bool canSpeak(lastSpeak) {
    return DateTime.now().difference(lastSpeak).inSeconds >
        ExerciseConsts.speakEverySeconds;
  }
}