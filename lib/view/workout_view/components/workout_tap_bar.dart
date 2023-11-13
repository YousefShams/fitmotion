import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class WorkoutTapBar extends StatelessWidget {
  const WorkoutTapBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.navBarColor,
      child: TabBar(
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: [
          Tab(
            child: Text(
              "Yoga",
              style: AppStyles.tabBarTextStyle()
            ),
          ),
          Tab(
            child: Text(
              "Fitness",
              style: AppStyles.tabBarTextStyle(),
            )
          )
        ],
        splashBorderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10)
        ),
      ),
    );
  }
}
