import 'package:flutter/material.dart';

import '../../../shared/components/page_title.dart';
import '../../../shared/components/wave_shape.dart';
import '../../../shared/styles/AppStyles.dart';

class ContinueJourneyTitle extends StatelessWidget {
  const ContinueJourneyTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WavyConatiner(
      child: Container(
        width: double.infinity,
        color: AppStyles.primaryColor,
        height: 110,
        padding: const EdgeInsets.only(left: 20, top: 15),
        child: const PageTitle("Continue your journey"),
      ),
    );
  }
}
