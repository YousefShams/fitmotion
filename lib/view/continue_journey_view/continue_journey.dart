import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/exercise_list_screen.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'components/continue_journey_bloc.dart';


class ContinueJourneyScreen extends StatelessWidget {
  const ContinueJourneyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ContinueJourneyBloc(
      builder : (cubit) {
        return ExerciseListScreen(
          exercises: cubit.poses,
          onStartPressed: cubit.onStartPressed,
          seconds: cubit.getSeconds(),
          isRecommendedList: true,
          title: AppStrings.dailyExercises,
        );
      }
    );
  }
}
