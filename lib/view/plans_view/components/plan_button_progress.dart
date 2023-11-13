import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class PlanButtonProgress extends StatelessWidget {
  final int daysCompleted;
  final int completePercentage;
  final int dayRemaining;

  const PlanButtonProgress({Key? key,
    required this.daysCompleted, required this.completePercentage,
    required this.dayRemaining}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text("$dayRemaining days left", maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 12),),
              ),
              Text("$completePercentage%", style:
              const TextStyle(color: Colors.blueGrey, fontSize: 12,
                  fontWeight: FontWeight.w500),),

            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: completePercentage/100, minHeight: 7,
            borderRadius: BorderRadius.circular(20),
            backgroundColor: AppStyles.primaryColorDarker.withOpacity(0.3),
            color: AppStyles.primaryColorDark,
          )
        ],
      ),
    );
  }
}
