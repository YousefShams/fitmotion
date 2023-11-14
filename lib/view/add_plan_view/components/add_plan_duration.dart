import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import '../../../shared/styles/app_styles.dart';

class AddPlanDuration extends StatelessWidget {

  final Object groupValue;
  final Function changeEvent;


  const AddPlanDuration(this.groupValue, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Radio(
                      value: 1,
                      groupValue: groupValue,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text(AppStrings.oneDayPlan),
                  ],
                ),
                Row(
                  children: [
                    Radio(
                      value: 28,
                      groupValue: groupValue,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text(AppStrings.fourWeekPlan),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
