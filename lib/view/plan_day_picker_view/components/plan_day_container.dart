import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/view/plan_day_picker_view/components/plan_day_button.dart';

class PlanDayContainer extends StatelessWidget {
  final int weekIndex;
  final int daysCompleted;
  final MonthlyPlan monthlyPlan;
  const PlanDayContainer({Key? key, required this.weekIndex,
    required this.daysCompleted, required this.monthlyPlan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 180,
        padding: const EdgeInsets.all(20), margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.grey[100], borderRadius: BorderRadius.circular(20)
        ),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:4),
          itemCount: 8,
          itemBuilder: (context, index) {
            final dayIndex = (weekIndex*7)+index;
            if(index==7) {
              return FittedBox(
                child: Transform.scale(
                  alignment: const Alignment(-0.47, -0.10),
                  scale: 0.5,
                  child: Icon(
                    FontAwesomeIcons.medal,
                    color: (monthlyPlan.weeksCompleted >= weekIndex+1)
                           ? Colors.orange : Colors.grey
                  )
                ),
              );
            }
            return PlanDayButton(index: dayIndex, monthlyPlan: monthlyPlan,);
          },
        ),
      ),
    );
  }
}
