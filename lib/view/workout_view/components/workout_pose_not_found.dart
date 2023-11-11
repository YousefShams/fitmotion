import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class WorkoutPoseNotFound extends StatelessWidget {
  const WorkoutPoseNotFound({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 180, horizontal: 8),
      child: Center(
          child: Text(
            "Sorry, this pose is not found..",
            style: AppStyles.infoMessageStyle(),
            textAlign: TextAlign.center,
          )
      ),
    );
  }
}
