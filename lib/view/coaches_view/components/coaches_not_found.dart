import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachesNotFound extends StatelessWidget {
  const CoachesNotFound({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
          "Sorry, this coach is not found..\nTry searching for another coach.",
          style: AppStyles.infoMessageStyle(),
          textAlign: TextAlign.center,
        )
    );
  }
}
