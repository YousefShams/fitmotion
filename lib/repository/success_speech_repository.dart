// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:math';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import '../shared/constants/exercise_constants.dart';

class SuccessSpeechRepository {

  static const cheeringStrings = ["Good work", "Keep up", "You are doing a great job", "Impressive", "You rock",  "Awesome"];

  final audio = AudioService();
  //final wooAudioPaths = [AssetsData.heyWooAudio, AssetsData.wooAudio];

  Future<DateTime> speakCheers(DateTime lastSpeak, double prevCounter, double currCounter) async {

    if(currCounter >= prevCounter+ExerciseConsts.fitnessScoreAddFactor) audio.play(AssetsData.positiveAudio);

    if(canSpeak(lastSpeak)) {
      if(currCounter > prevCounter) {
        final cheeringString = cheeringStrings[ Random().nextInt(cheeringStrings.length) ];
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
    return DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds;
  }
}