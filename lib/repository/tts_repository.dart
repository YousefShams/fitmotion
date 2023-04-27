import 'package:flutter_tts/flutter_tts.dart';

class TtsRepository{
  static final FlutterTts _ttsObject = FlutterTts();


  static Future<void> speak(String text) async {

      await _ttsObject.speak(text);

  }

  static Future<void> stop() async {
    await _ttsObject.stop();
  }

  static Future setVoice(double pitch, double speechRate) async {
    await _ttsObject.setPitch(pitch);
    await _ttsObject.setSpeechRate(speechRate);
  }
}
