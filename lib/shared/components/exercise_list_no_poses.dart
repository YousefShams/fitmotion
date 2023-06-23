import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/view_model/continue_journey_view_model/continue_journey_cubit.dart';

class ExerciseListNoPoses extends StatelessWidget {
  final bool isRecommendedList;
  const ExerciseListNoPoses({Key? key, required this.isRecommendedList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    dynamic cubit = (isRecommendedList) ? ContinueJourneyCubit.get(context) : null;
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Spacer(),
            Lottie.asset(AssetsData.continueJourneyBreakImage, height: 200,
            frameRate: FrameRate(60)
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                (isRecommendedList) ?
                "You are done for today.\nTake a rest and comeback tomorrow!"
                    : "No exercises for this plan, check back later.",
                style: AppStyles.infoMessageStyle(size: 22),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 15),
            (isRecommendedList) ? DefaultButton(text: "Show now", onPressed: cubit.showExercises, color: AppStyles.primaryColorDarker.withOpacity(0.65),) : const SizedBox.shrink(),
            const Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
