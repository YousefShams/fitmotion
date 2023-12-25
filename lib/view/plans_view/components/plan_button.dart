import 'dart:math';

import 'package:fitmotion/shared/components/rewarded_ad_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/monthly_plan.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import '../../../shared/styles/app_styles.dart';
import 'plan_button_image_container.dart';
import 'plan_button_text.dart';

class PlanButton extends StatelessWidget {
  final MonthlyPlan monthlyPlan;
  final int index;
  const PlanButton({Key? key, required this.monthlyPlan, 
    this.index = 0}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const buttonHeight = 150.0;
    const bgHeight = (buttonHeight-20);
    final bgColor = AppStyles.navBarColor.withOpacity(0.17);

    return DefaultAnimationWidget(
      offsetStartX: (index%2==0 ? 1 : -1) * 40 * (index+1),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20,0,20,20),
        child: GestureDetector(
          onTap: (){
            showRewardedAdBottomSheet(context, () {
              Navigator.pushReplacementNamed(context,
                  AppRoutes.planDayPickerRoute, arguments: monthlyPlan);
            });
          },
          child: SizedBox(
            height: buttonHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                PlanButtonContent(
                    title: monthlyPlan.name,
                    daysCompleted: monthlyPlan.daysCompleted,
                    dayRemaining : monthlyPlan.daysRemaining,
                    completePercentage : monthlyPlan.daysCompletedPercentage,
                    color: bgColor, height : bgHeight
                ),
                PlanButtonImage(
                    color: AppStyles.primaryColor.withOpacity(max(0.5, 1-(index*0.2))),
                    imgPath: monthlyPlan.animationPath,
                    bgColor: bgColor,
                    height: buttonHeight,
                    bgHeight : bgHeight
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}