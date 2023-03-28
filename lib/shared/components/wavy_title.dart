import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/components/wave_shape.dart';

import '../styles/AppStyles.dart';

class WavyTitle extends StatelessWidget {
  final String title;
  const WavyTitle({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WavyConatiner(
      child: Container(
        width: double.infinity,
        color: AppStyles.navBarColor,
        height: 125,
        padding: const EdgeInsets.only(left: 20, top: 15),
        child: PageTitle(title),
      ),
    );
  }
}
