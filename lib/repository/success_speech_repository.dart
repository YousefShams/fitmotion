// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:math';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/enums/activity_type_enum.dart';
import 'package:onboarding/shared/enums/exercise_mode.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'package:onboarding/shared/services/utils.dart';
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


  bool canSpeak(lastSpeak) {
    return DateTime.now().difference(lastSpeak).inSeconds >
        ExerciseConsts.speakEverySeconds;
  }
}