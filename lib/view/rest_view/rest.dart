import 'package:flutter/material.dart';
import 'package:onboarding/view/rest_view/components/rest_bloc.dart';
import 'package:onboarding/view/rest_view/components/rest_buttons.dart';
import 'package:onboarding/view/rest_view/components/rest_next_exercise_details.dart';
import 'package:onboarding/view/rest_view/components/rest_timer.dart';
import 'package:onboarding/view/rest_view/components/rest_title.dart';
import '../../shared/styles/app_styles.dart';


class RestScreen extends StatelessWidget {
  const RestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return RestBloc(
      builder: (cubit) =>
          Scaffold(
            backgroundColor: AppStyles.restScreenColor,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: screenHeight/4),
                RestTitle(isFirstPose: cubit.isFirstPose,),
                RestTimer(restCounter: cubit.restCounter),
                RestButtons(
                  onAddPressed: cubit.addRestTime,
                  onSkipPressed: cubit.skipRestTime,
                  timeAddFactor: cubit.restTimeAddFactor,
                ),
                RestExerciseDetails(
                    exerciseName: cubit.pose.name,
                    onPressed: cubit.onNavigateToDetails,
                    imgPath: cubit.pose.imageUrl, exerciseTime: cubit.pose.time, pose: cubit.pose,
                ),
              ],
            ),
          ),
    );
  }
}
