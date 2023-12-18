import 'package:flutter/material.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:fitmotion/view/explore_view/components/explore_button.dart';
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
      appBar: FitmotionAppBar(context),
      body: ListView(
        children: [
          const ExploreTitle(),
          ExpansionTile(
            tilePadding: const EdgeInsetsDirectional.only(end: 20),
            childrenPadding: EdgeInsets.zero,
            shape: Border.all(width: 0, color: Theme.of(context).scaffoldBackgroundColor),
            initiallyExpanded: true,
            title: const PageSubtitle(subtitle: AppStrings.dailyPrograms),
            children: List.generate(programs.length, (index) =>
                ExploreButton(
                  color: AppStyles.exploreColors[index],
                  dailyPlan: programs[index],
                  index: index,
                )
            )),
          ExpansionTile(
              tilePadding: const EdgeInsetsDirectional.only(end: 20),
              childrenPadding: EdgeInsets.zero,
              shape: Border.all(width: 0, color: Theme.of(context).scaffoldBackgroundColor),
              initiallyExpanded: true,
              title: const PageSubtitle(subtitle: AppStrings.dailyYoga),
              children: List.generate(yogaPlans.length, (index) =>
                  ExploreButton(
                    color: AppStyles.exploreColors[index+programs.length],
                    dailyPlan: yogaPlans[index],
                    index: index,
                  )
              )
          ),
          ExpansionTile(
              tilePadding: const EdgeInsetsDirectional.only(end: 20),
              childrenPadding: EdgeInsets.zero,
              shape: Border.all(width: 0, color: Theme.of(context).scaffoldBackgroundColor),
              initiallyExpanded: true,
              title: const PageSubtitle(subtitle: AppStrings.dailyWorkout),
              children: List.generate(plans.length, (index) =>
                  ExploreButton(
                    color: AppStyles.exploreColors[index+programs.length+yogaPlans.length],
                    dailyPlan: plans[index],
                    index: index,
                  )
              )
          ),
          const SizedBox(height: 10)
        ]
      ),
    );
  }
}
