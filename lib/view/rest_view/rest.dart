import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view/rest_view/components/rest_buttons.dart';
import 'package:onboarding/view/rest_view/components/rest_next_exercise_details.dart';
import 'package:onboarding/view/rest_view/components/rest_timer.dart';
import 'package:onboarding/view/rest_view/components/rest_title.dart';


class RestScreen extends StatelessWidget {
  const RestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFF00FC91),//AppStyles.primaryColorDarker,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: h/4),
          const RestTitle(),
          const RestTimer(restCounter: 30),
          const RestButtons(),
          const RestNextExerciseDetails(exerciseName: "Warrior",
              imgPath: AssetsData.warrior2Image, exerciseTime: 30),
        ],
      ),
    );
  }
}
