import 'dart:math';

import 'package:flutter/material.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/components/default_button.dart';

class SettingTtsScreen extends StatefulWidget {
  const SettingTtsScreen({Key? key}) : super(key: key);

  @override
  State<SettingTtsScreen> createState() => _SettingTtsScreenState();
}

class _SettingTtsScreenState extends State<SettingTtsScreen> {
  
  double pitch = 0.5;
  double speed = 0.15;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Voice Settings")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            const Text("Voice Pitch"),
            Slider(value: pitch, min: 0.5, max: 2,
            onChanged: (double val){
              setState(() {
                pitch = val;
              });
            },
            ),
            const SizedBox(height: 20),
            const Text("Voice Speed"),
            Slider(value: speed, min: 0.0, max: 1.0,
              onChanged: (double val){
                setState(() {
                  speed = val;
                });
              },
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: DefaultButton(text: "Test", size: 20, onPressed: () async {
                    print("${pitch}, $speed");
                    await TtsRepository.setVoice(pitch, speed);
                    await TtsRepository.speak("Hello, you are now testing your coach voice");
                  }),
                ),
                const SizedBox(width: 20),
                Expanded(child: DefaultButton(text: "Confirm", size: 20, onPressed: () async {
                  await TtsRepository.setVoice(pitch, speed);
                  Navigator.pop(context);
                }))
              ],
            )
          ],
        ),
      ),
    );
  }
}
