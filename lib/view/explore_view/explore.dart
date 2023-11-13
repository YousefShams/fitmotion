import 'package:flutter/material.dart';
import 'package:onboarding/data/plans/plans_data.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/model/plan_type.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/explore_view/components/explore_button.dart';
import '../../shared/components/page_subtitle.dart';
import 'components/explore_title.dart';


class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final allPlans = dailyPlans.values.map((e) => DailyPlan.fromJson(e)).toList();
    final programs = allPlans.where((e) => e.title == AppStrings.dailyPrograms).toList();
    final plans = allPlans.where((e) => e.title == AppStrings.dailyPlans).toList();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExploreTitle(),
          const PageSubtitle(subtitle: AppStrings.dailyPrograms),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: programs.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) => ExploreButton(
                color: AppStyles.explorePlansColors[programs[index].category]
                    ?? AppStyles.primaryColor,
                title: programs[index].name,
                subtitle: programs[index].subtitle,
                planType: PlanType(false, programs[index].id),
                imgPath: programs[index].animationPath, key: Key("$index")),
          ),
          const PageSubtitle(subtitle: AppStrings.dailyPlans),
          ListView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: plans.length,
            itemBuilder: (context, index) {
              return ExploreButton(
                  color: AppStyles.explorePlansColors[plans[index].category]
                      ?? AppStyles.primaryColor,
                  title: plans[index].name,
                  subtitle: plans[index].subtitle,
                  planType: PlanType(false, plans[index].id),
                  imgPath: plans[index].animationPath, key: Key(plans[index].id)
              );
            },
          ),
          const SizedBox(height: 60)
        ]
    ));
  }
}
