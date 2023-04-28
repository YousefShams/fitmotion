import 'package:flutter_tts/flutter_tts.dart';
import 'package:onboarding/data/local/local_api.dart';

import '../shared/constants/database_keys.dart';

class TtsRepository{

  static final FlutterTts _ttsObject = FlutterTts();

  static Future<void> speak(String text) async {
      await _ttsObject.speak(text);
  }

  static Future<void> stop() async {
    await _ttsObject.stop();
  }

  static Future initialize() async {
    final localApi = LocalApi();
    final ttsSettings = await localApi.getAllData(DBKeys.settingsBoxKey);
    if(ttsSettings[DBKeys.ttsPitchKey]!=null) {
      await setTtsSettings(ttsSettings[DBKeys.ttsPitchKey], ttsSettings[DBKeys.ttsSpeedKey]);
    }
  }

  static Future setTtsSettings(double pitch, double speechRate) async {
    await _ttsObject.setPitch(pitch);
    await _ttsObject.setSpeechRate(speechRate);
  }
}
