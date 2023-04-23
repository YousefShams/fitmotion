import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';


class SettingsTitle extends StatelessWidget {
  const SettingsTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const WavyTitle(title: "Settings");
  }
}
