// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/database_keys.dart';

class SettingTtsScreen extends StatefulWidget {
  const SettingTtsScreen({Key? key}) : super(key: key);

  @override
  State<SettingTtsScreen> createState() => _SettingTtsScreenState();
}

class _SettingTtsScreenState extends State<SettingTtsScreen> {
  late Future<Map> _settingsData;

  double pitch = 0.5;
  double speed = 0.4;

  @override
  void initState() {
    super.initState();
    _settingsData = getSettingsData();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map>(
      future: _settingsData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        else {
          pitch = snapshot.data?[DBKeys.ttsPitchKey] ?? pitch;
          speed = snapshot.data?[DBKeys.ttsSpeedKey] ?? speed;

          return Scaffold(
            appBar: AppBar(title: const Text("Voice Settings")),
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: StatefulBuilder(builder: (context, setState)=>
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 50),
                      const Text("Voice Pitch"),
                      Slider(value: pitch, min: 0.5, max: 2, onChanged: (double val) {setState(() {pitch = val;});},),
                      const SizedBox(height: 20),
                      const Text("Voice Speed"),
                      Slider(value: speed, min: 0.0, max: 1.0, onChanged: (double val) {setState(() {speed = val;});},),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: DefaultButton(text: "Test", size: 20, onPressed: () async {
                              await TtsRepository.setTtsSettings(pitch, speed);
                              await TtsRepository.speak("Hello, you are now testing your coach voice");},
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                              child: DefaultButton(text: "Confirm", size: 20, onPressed: () async {
                                await saveTtsSettings(pitch, speed);
                                await TtsRepository.setTtsSettings(pitch, speed);
                                Navigator.pop(context);
                              },
                              ))
                        ],
                      )
                    ],
                  )
              ),
            ),
          );
        }
      },
    );
  }

  Future saveTtsSettings(double pitch, double speed) async {
    final localApi = LocalApi();
    final settingsData = {DBKeys.ttsPitchKey: pitch, DBKeys.ttsSpeedKey: speed};
    await localApi.saveData(value: settingsData, databaseName: DBKeys.settingsBoxKey);
  }

  Future<Map> getSettingsData() async {
    final localApi = LocalApi();
    final settingsData = await localApi.getAllData(DBKeys.settingsBoxKey);
    return settingsData;
  }
}
