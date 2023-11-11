// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:math';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import '../shared/constants/exercise_constants.dart';

class SuccessSpeechRepository {

  final audio = AudioService();
  //final wooAudioPaths = [AssetsData.heyWooAudio, AssetsData.wooAudio];

  Future<DateTime> speakCheers(DateTime lastSpeak, double prevCounter, double currCounter) async {

    if(currCounter >= prevCounter+ExerciseConsts.fitnessScoreAddFactor) audio.play(AssetsData.positiveAudio);

    if(canSpeak(lastSpeak)) {
      if(currCounter > prevCounter) {
        final cheeringString = AppStrings.cheeringStrings[
          Random().nextInt(AppStrings.cheeringStrings.length) ];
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


  bool canSpeak(lastSpeak) {
    return DateTime.now().difference(lastSpeak).inSeconds >
        ExerciseConsts.speakEverySeconds;
  }
}