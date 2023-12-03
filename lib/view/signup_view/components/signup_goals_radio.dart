import 'package:flutter/material.dart';
import 'package:onboarding/shared/enums/user_goals_enum.dart';
import '../../../shared/styles/app_styles.dart';

class SignupGoalsRadio extends StatelessWidget {
  final Object groupValue;
  final Function changeEvent;
  const SignupGoalsRadio(this.groupValue, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0,0,0,20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text("Goals"),
            const SizedBox(height: 5),
              Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Radio(
                      value: UserGoal.fatLoss,
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Fat Loss"),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Radio(
                      value: UserGoal.stayFit,
                      groupValue: groupValue,
                      onChanged: (value){
                        changeEvent(value);
                      },
                      activeColor: AppStyles.primaryColorDarker,
                    ),
                    const Text("Stay Fit"),
                  ],
                ),
                const SizedBox( width: 40 )
              ],
            ),
            Row(
              children: [
                Radio(
                  value: UserGoal.buildingMuscles,
                  groupValue: groupValue,
                  onChanged: (value){
                    changeEvent(value);
                  },
                  activeColor: AppStyles.primaryColorDarker,
                ),
                const Text("Building Muscles"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
