import 'package:fitmotion/shared/components/rewarded_ad_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/daily_plan.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import '../../../shared/routes/app_routes.dart';
import 'explore_button_image_container.dart';
import 'explore_button_text.dart';

class ExploreButton extends StatelessWidget {
  final Color color;
  final DailyPlan dailyPlan;
  final int index;

  const ExploreButton({Key? key, this.color = AppStyles.primaryColorDarker,
    required this.dailyPlan, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const buttonHeight = 150.0;
    const bgHeight = (buttonHeight-20);
    final bgColor = color.withOpacity(0.17);

    return DefaultAnimationWidget(
      offsetStartX: 35 * (index+1),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20,0,20,20),
        child: GestureDetector(
          onTap: (){
            showRewardedAdBottomSheet(context, (){
              Navigator.pushReplacementNamed(context, AppRoutes.programExercisesRoute,
                  arguments: dailyPlan);
            });
          },
          child: SizedBox(
            height: buttonHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ExploreButtonText(title: dailyPlan.name, subtitle: dailyPlan.subtitle,
                  color: bgColor, height : bgHeight),
                ExploreButtonImage(color: color, imgPath: dailyPlan.animationPath,
                    bgColor: bgColor, height: buttonHeight, bgHeight : bgHeight)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
