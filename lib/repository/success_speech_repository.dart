
import 'dart:math';

import 'package:onboarding/repository/tts_repository.dart';

import '../shared/constants/exercise_constants.dart';

class SuccessSpeechRepository {

  static const cheeringStrings = ["Good work", "Keep up", "You are doing a great job", "Impressive", "You rock",  "Awesome"];

  Future<DateTime> speakCheers(DateTime lastSpeak, double prevCounter, double currCounter) async {
    if(DateTime.now().difference(lastSpeak).inSeconds > ExerciseConsts.speakEverySeconds) {
      if(currCounter > prevCounter) {
        final cheeringString = cheeringStrings[ Random().nextInt(cheeringStrings.length-1) ];
        await TtsRepository.speak(cheeringString);
        return DateTime.now();
      }
    }
    return lastSpeak;
  }

}