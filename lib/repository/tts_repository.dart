// ignore_for_file: empty_catches

import 'package:flutter_tts/flutter_tts.dart';
import 'package:onboarding/data/local/local_api.dart';

import '../shared/constants/database_keys.dart';

class TtsRepository{

  static final FlutterTts _ttsObject = FlutterTts();

  static Future<void> speak(String text) async {
      try {
        await _ttsObject.speak(text);
      }
      catch(e) {

      }
  }

  static Future<void> stop() async {
    try {
      await _ttsObject.stop();
    }
    catch(e) {

    }
  }


  static Future initialize() async {
    final localApi = LocalApi();
    final ttsSettings = localApi.getAllData(DBKeys.settingsBoxKey);
    if(ttsSettings[DBKeys.ttsPitchKey]!=null) {
      await setTtsSettings(ttsSettings[DBKeys.ttsPitchKey], ttsSettings[DBKeys.ttsSpeedKey]);
    }
  }

  static Future setTtsSettings(double pitch, double speechRate) async {
    try {
      await _ttsObject.setPitch(pitch);
      await _ttsObject.setSpeechRate(speechRate);
    }
    catch(e) {}
  }

  static Future setSpeechRate(double speechRate) async {
    try {
      await _ttsObject.setSpeechRate(speechRate);
    }
    catch(e) {}
  }
}
