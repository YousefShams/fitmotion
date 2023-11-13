import 'package:flutter/material.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

import '../../../shared/routes/app_routes.dart';

class PlanDayButton extends StatelessWidget {
  final int index;
  final MonthlyPlan monthlyPlan;
  int get dayNumber => index +1;


  const PlanDayButton({Key? key, required this.index,
    required this.monthlyPlan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final contentColor = monthlyPlan.isDone(dayNumber) ? Colors.white :
          (monthlyPlan.isDayInFuture(dayNumber) ? Colors.grey : AppStyles.primaryColorDarker);
    final bgColor = monthlyPlan.isDone(dayNumber) ? AppStyles.primaryColorDark : Colors.transparent;
    final iconColor = monthlyPlan.isDayInFuture(dayNumber) ? Colors.grey : AppStyles.primaryColorDark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          return FittedBox(
            child: SizedBox(
              height: constraints.maxHeight,
              width: constraints.maxWidth,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: monthlyPlan.isDayInFuture(dayNumber) ? null : (){
                        monthlyPlan.setDaySelectedIndex(index);
                        Navigator.pushNamed(context,
                            AppRoutes.monthlyPlanExercisesListRoute,arguments: monthlyPlan);
                      },
                      style: ButtonStyle(
                          side: (!monthlyPlan.isDayInFuture(dayNumber)) ? null
                              : const MaterialStatePropertyAll(BorderSide(color: Colors.grey)),
                          backgroundColor: MaterialStatePropertyAll(bgColor)),
                      child: Visibility(
                        visible: monthlyPlan.isDone(dayNumber),
                        replacement: Text(
                          "$dayNumber",
                          style: TextStyle(color: contentColor,
                              fontWeight: monthlyPlan.isCurrentDay(dayNumber)
                                  ? FontWeight.w700: null),
                        ),
                        child: Icon(Icons.check, size: 20, color : contentColor ),
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_right_rounded, color: iconColor),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
