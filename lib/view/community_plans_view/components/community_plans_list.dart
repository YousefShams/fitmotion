import 'package:flutter/material.dart';
import 'package:fitmotion/model/community_plan.dart';
import 'package:fitmotion/model/daily_plan.dart';
import 'package:fitmotion/model/monthly_plan.dart';
import 'package:fitmotion/view/community_plans_view/components/community_empty_plans.dart';
import 'package:fitmotion/view/community_plans_view/components/community_plans_item_container.dart';
import 'package:fitmotion/view/explore_view/components/explore_button.dart';
import 'package:fitmotion/view/plans_view/components/plan_button.dart';


class CommunityPlansList extends StatelessWidget {
  final bool isMonthly;
  final List<CommunityPlan> plans;
  final Function onLike;
  final Function getIsLiked;

  const CommunityPlansList({Key? key, required this.isMonthly,
    required this.plans, required this.onLike,
    required this.getIsLiked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Visibility(
        visible: plans.isNotEmpty,
        replacement: const CommunityEmptyPlans(),
        child: ListView.builder(
          itemCount: plans.length,
          itemBuilder: (context,i) {
            if(isMonthly) {
              return CommunityPlanItemContainer(
                 onLike: () { onLike(i); },
                 isLiked: getIsLiked(i),
                 child: PlanButton(monthlyPlan: plans[i].plan as MonthlyPlan)
              );
            }
            else {
              return CommunityPlanItemContainer(
                  onLike: () { onLike(i); },
                  isLiked: getIsLiked(i),
                  child: ExploreButton(
                    dailyPlan: plans[i].plan as DailyPlan,
                    index: i,
                  )
              );
            }
          },
        ),
      ),
    );
  }
}
