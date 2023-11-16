import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_subtitle.dart';
import 'package:onboarding/shared/constants/app_strings.dart';

class CommunityPlanTitle extends StatelessWidget {
  final Function(bool)? onTogglePlanType;
  final bool isMonthly;

  const CommunityPlanTitle({Key? key, required this.onTogglePlanType,
    required this.isMonthly}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PageSubtitle(subtitle: (isMonthly)
              ? AppStrings.monthlyPlans : AppStrings.dailyPlans),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 15),
            child: Switch(value: isMonthly, onChanged: onTogglePlanType),
          ),
        ],
      ),
    );
  }
}
