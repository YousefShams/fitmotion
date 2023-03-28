import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';

class ContinueJourneyTitle extends StatelessWidget {
  const ContinueJourneyTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const WavyTitle(
      title: "Daily Exercises",
    );
  }
}
