import 'package:flutter/material.dart';
import 'package:onboarding/model/monthly_plan.dart';
import '../../../shared/routes/app_routes.dart';
import '../../../shared/styles/app_styles.dart';
import 'plan_button_image_container.dart';
import 'plan_button_text.dart';

class PlanButton extends StatelessWidget {
  final MonthlyPlan monthlyPlan;
  const PlanButton({Key? key, required this.monthlyPlan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const buttonHeight = 150.0;
    const bgHeight = (buttonHeight-20);
    final bgColor = AppStyles.primaryColorDarker.withOpacity(0.17);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20,0,20,20),
      child: GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, AppRoutes.monthlyPlanExercisesListRoute,
              arguments: monthlyPlan);
        },
        child: SizedBox(
          height: buttonHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PlanButtonContent(
                  title: monthlyPlan.name,
                  daysCompleted: monthlyPlan.daysCompleted,
                  color: bgColor, height : bgHeight),
              PlanButtonImage(
                  color: AppStyles.primaryColorDarker, imgPath: monthlyPlan.animationPath,
                  bgColor: bgColor, height: buttonHeight, bgHeight : bgHeight
              )
            ],
          ),
        ),
      ),
    );
  }
}