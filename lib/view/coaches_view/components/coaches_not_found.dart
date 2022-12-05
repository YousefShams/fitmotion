import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachesNotFound extends StatelessWidget {
  const CoachesNotFound({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
          child: Text(
            "Sorry, this coach is not found..",
            style: AppStyles.infoMessageStyle(),
            textAlign: TextAlign.center,
          )
      ),
    );
  }
}
