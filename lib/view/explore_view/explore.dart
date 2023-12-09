import 'package:flutter/material.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/explore_view/components/explore_button.dart';
import '../../shared/components/app_bar.dart';
import '../../shared/components/page_subtitle.dart';
import 'components/explore_title.dart';


class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final allPlans = UserRepository(LocalApi(), RemoteApi()).getAppDailyPlans();
    final programs = allPlans.where((e) => e.title == AppStrings.dailyPrograms).toList();
    final plans = allPlans.where((e) => e.title == AppStrings.dailyWorkout).toList();
    final yogaPlans = allPlans.where((e) => e.title == AppStrings.dailyYoga).toList();

    return Scaffold(
      appBar: FitkitAppBar(context),
      body: ListView(
        children: [
          const ExploreTitle(),
          const PageSubtitle(subtitle: AppStrings.dailyPrograms),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: programs.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) => ExploreButton(
              color: AppStyles.exploreColors[index],
              dailyPlan: programs[index],
              index: index,
            )
          ),
          const PageSubtitle(subtitle: AppStrings.dailyYoga),
          ListView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: yogaPlans.length,
            itemBuilder: (context, index) {
              return ExploreButton(
                color: AppStyles.exploreColors[index+programs.length],
                dailyPlan: yogaPlans[index],
                index: index,
              );
            },
          ),
          const PageSubtitle(subtitle: AppStrings.dailyWorkout),
          ListView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: plans.length,
            itemBuilder: (context, index) {
              return ExploreButton(
                color: AppStyles.exploreColors[index+programs.length+yogaPlans.length],
                dailyPlan: plans[index],
                index: index,
              );
            },
          ),
          const SizedBox(height: 10)
        ]
      ),
    );
  }
}
