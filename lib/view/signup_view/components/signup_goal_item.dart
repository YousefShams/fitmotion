import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/enums/user_goals_enum.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class SignupGoalItem extends StatelessWidget {
  final UserGoal itemGoal;
  final UserGoal currentGoal;
  final Function onTap;
  const SignupGoalItem({Key? key, required this.itemGoal,
    required this.currentGoal, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { onTap(itemGoal); },
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
            width: double.maxFinite,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blueGrey[50]!, width: 2),
              borderRadius: BorderRadius.circular(15),
              color: AppStyles.goalsColors[itemGoal]!.withOpacity(
                  (currentGoal==itemGoal) ? 1.0 : 0.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end:8.0),
                  child: Text(
                      AppStrings.goalsSignupStrings[itemGoal]!,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          overflow: TextOverflow.clip,
                          fontWeight: FontWeight.w700,
                          color: currentGoal==itemGoal ? Colors.white : null)
                  ),
                ),
                Expanded(
                    child: SvgPicture.asset(
                        AssetsData.goalsAssets[itemGoal]!,
                        alignment: AlignmentDirectional.centerEnd,
                        height: 90
                    )
                )
              ],
            ),
          ),
          Visibility(
            visible: itemGoal == currentGoal,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: 20.0, end: 10),
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.white,
                child: Icon(Icons.check_rounded,
                    color: AppStyles.goalsColors[itemGoal]!, size: 17),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
