// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:path/path.dart';
import 'dart:math';

import 'package:path_provider/path_provider.dart';

import '../constants/database_keys.dart';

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

  String getRandomWorkoutMusic(ActivityType exerciseType, List<String> skippedMusic) {
    List<String> audioPlaylist = [];

    if(exerciseType == ActivityType.yoga) {
      audioPlaylist.addAll(AssetsData.yogaAudios);
    } else {
      audioPlaylist.addAll(AssetsData.fitnessAudios);
    }

    if(skippedMusic.length <= audioPlaylist.length-1) {
      audioPlaylist.removeWhere((audio) => skippedMusic.contains(audio));
    } else {
      final start = skippedMusic.length - (audioPlaylist.length/2).round();
      audioPlaylist.removeWhere((audio) =>
          skippedMusic.sublist(start,skippedMusic.length).contains(audio));
    }

    final randomIndex = Random(DateTime.now().millisecondsSinceEpoch).nextInt(audioPlaylist.length);
    return audioPlaylist[randomIndex];
  }

  Future playWorkoutMusic(ActivityType exerciseType,
      double yogaVolume, double fitnessVolume, String musicTrack) async {

    final volume = exerciseType == ActivityType.yoga ? yogaVolume : fitnessVolume;
    final appDirectory = await getApplicationDocumentsDirectory();
    final musicFile = File(join(appDirectory.path,DBKeys.storageAudioPath,musicTrack));
    await workoutPlayer.stop();
    await workoutPlayer.setReleaseMode(ReleaseMode.loop);
    await workoutPlayer.setVolume(volume);
    await workoutPlayer.play(DeviceFileSource(musicFile.path));
  }

  Future stopWorkoutMusic() async {
    await workoutPlayer.stop();
  }
}