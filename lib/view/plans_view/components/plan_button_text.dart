import 'package:flutter/material.dart';
import 'package:onboarding/view/plans_view/components/plan_button_progress.dart';

class PlanButtonContent extends StatelessWidget {
  final String title;
  final int daysCompleted;
  final int dayRemaining;
  final int completePercentage;
  final Color color;
  final double height;
  const PlanButtonContent({Key? key, required this.title,
    required this.daysCompleted, required this.color, required this.height,
    required this.completePercentage, required this.dayRemaining}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20,10,5,10),
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              topRight: Radius.circular(0),
              bottomRight: Radius.circular(0)
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(flex: 1),
            Text(title, maxLines: 2, overflow: TextOverflow.clip,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const Spacer(flex : 2),
            PlanButtonProgress(daysCompleted: daysCompleted,
                dayRemaining : dayRemaining,
                completePercentage: completePercentage),
            const Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
