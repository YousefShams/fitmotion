import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class WorkoutTapBar extends StatelessWidget {
  const WorkoutTapBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.navBarColor,
      child: TabBar(
        indicatorSize: TabBarIndicatorSize.tab,
        splashBorderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10)
        ),
        tabs: [
          Tab(
            child: Text(
              AppStrings.yogaTabBar,
              style: AppStyles.tabBarTextStyle()
            ),
          ),
          Tab(
            child: Text(
              AppStrings.fitnessTabBar,
              style: AppStyles.tabBarTextStyle(),
            )
          )
        ],

      ),
    );
  }
}
