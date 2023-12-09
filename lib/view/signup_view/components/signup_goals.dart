import 'package:flutter/material.dart';
import 'package:onboarding/shared/enums/user_goals_enum.dart';
import 'package:onboarding/view/signup_view/components/signup_goal_item.dart';
import '../../../shared/components/page_title.dart';

class SignupGoals extends StatelessWidget {
  final UserGoal currentGoal;
  final Function changeEvent;
  const SignupGoals(this.currentGoal, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const PageTitle("What goals do you want to achieve?",
              align: TextAlign.center,topPadding: 0),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.builder(
                itemCount: UserGoal.values.length,
                itemBuilder: (context,index) => SignupGoalItem(
                  itemGoal: [UserGoal.buildingMuscles,UserGoal.fatLoss,UserGoal.stayFit][index],
                  currentGoal: currentGoal, onTap: changeEvent
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
