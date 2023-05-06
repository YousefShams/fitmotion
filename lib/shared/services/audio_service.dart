import 'package:audioplayers/audioplayers.dart';
import 'package:onboarding/shared/constants/assets_data.dart';

class AudioService {

  AudioService._internal();

  static final _instance = AudioService._internal();
  
  factory AudioService() => _instance;

  static const _defaultVolume = 0.65;

  static bool welcome = false;
  
  static final bellPlayer = AudioPlayer();

  static Future initialize () async {
    await bellPlayer.audioCache.load(AssetsData.bellAudio);
  }
  
  Future play(String audioPath, {double volume= _defaultVolume}) async {
    final player = AudioPlayer();
    if(volume != _defaultVolume) await player.setVolume(volume);
    await player.play(AssetSource(audioPath));
  }

  Future playBellOnPress() async {
    await bellPlayer.stop();
    await bellPlayer.play(AssetSource(AssetsData.bellAudio));
  }

  Future playWelcomeSound() async {
    if(!welcome) await play(AssetsData.welcomeAudio,volume: 0.4);
    welcome = true;
  }
  
}