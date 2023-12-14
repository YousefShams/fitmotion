// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:audioplayers/audioplayers.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'dart:math';

class AudioService {

  AudioService._internal();

  static final _instance = AudioService._internal();
  
  factory AudioService() => _instance;

  static const defaultVolume = 0.65;

  static bool welcome = false;
  
  static final bellPlayer = AudioPlayer();
  static final workoutPlayer = AudioPlayer();

  static Future initialize() async {
    await bellPlayer.audioCache.load(AssetsData.bellAudio);
  }
  
  Future play(String audioPath, {double volume= defaultVolume}) async {
    final player = AudioPlayer();
    if(volume != defaultVolume) await player.setVolume(volume);
    await player.play(AssetSource(audioPath));
  }

  Future playBellOnPress() async {
    await bellPlayer.stop();
    await bellPlayer.play(AssetSource(AssetsData.bellAudio));
  }

  Future playWelcomeSound() async {
    if(!welcome) await play(AssetsData.welcomeAudio,volume: 0.5);
    welcome = true;
  }

  Future playWorkoutMusic(ActivityType exerciseType, double yogaVolume, double fitnessVolume) async {
    final yogaAudios = [AssetsData.yogaAudio,AssetsData.yoga2Audio];

    final fitnessAudios = [AssetsData.fitnessAudio,AssetsData.fitness2Audio,
      AssetsData.fitness3Audio,AssetsData.fitness4Audio, AssetsData.fitness5Audio,
      AssetsData.fitness6Audio, AssetsData.fitness7Audio, AssetsData.fitness8Audio];

    List<String> audios = [];
    final double volume;

    if(exerciseType == ActivityType.yoga) {
      audios.addAll(yogaAudios);
      volume = yogaVolume;
    } else {
      audios.addAll(fitnessAudios);
      volume = fitnessVolume;
    }

    final randomIndex = Random(DateTime.now().millisecondsSinceEpoch).nextInt(audios.length);
    await workoutPlayer.setReleaseMode(ReleaseMode.loop);
    await workoutPlayer.setVolume(volume);
    await workoutPlayer.play(AssetSource(audios[randomIndex]));
  }

  Future stopWorkoutMusic() async {
    await workoutPlayer.stop();
  }
}