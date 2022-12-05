import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class WorkoutPoseNotFound extends StatelessWidget {
  const WorkoutPoseNotFound({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
          "Sorry, this pose is not found..\nTry searching for another pose.",
          style: AppStyles.infoMessageStyle(),
          textAlign: TextAlign.center,
        )
    );
  }
}
