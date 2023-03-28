import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ContinueJourneyNoPoses extends StatelessWidget {
  const ContinueJourneyNoPoses({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.2),
      child: Center(
        child: Text(
          "You are done for today.\nTake a rest and comeback tomorrow!",
          style: AppStyles.infoMessageStyle(),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
