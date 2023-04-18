import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';

class ExploreTitle extends StatelessWidget {
  const ExploreTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 0),
        child: WavyTitle(title: "Explore")
    );
  }
}
