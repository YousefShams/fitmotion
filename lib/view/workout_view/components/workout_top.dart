import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/components/search_bar.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/shared/components/wave_shape.dart';
import 'package:onboarding/view_model/workout_view_model/workout_cubit.dart';

class WorkoutTitleAndSearch extends StatelessWidget {
  final bool isYoga;
  const WorkoutTitleAndSearch(this.isYoga, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WavyConatiner(
        child: Container(
          color: AppStyles.navBarColor,
          width: double.infinity,
          height: 155,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               PageTitle(
                (isYoga) ? AppStrings.yogaTitle : AppStrings.fitnessTitle,
                topPadding: 10,
              ),
              DefaultSearchBar(
                  (isYoga) ? WorkoutCubit.get(context).yogaSearchEvent : WorkoutCubit.get(context).fitnessSearchEvent,
                  controller: (isYoga) ? WorkoutCubit.get(context).yogaSearchController :  WorkoutCubit.get(context).fitnessSearchController,
              ),
              const SizedBox(height: 8,)
            ],
          ),
        )
    );
  }
}


