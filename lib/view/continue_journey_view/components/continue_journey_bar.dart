import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ContinueJourneyBar extends StatelessWidget {
  final int exercisesLength;
  const ContinueJourneyBar({Key? key, required this.exercisesLength}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 15, 0, 15),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppStyles.greyBorderColor!, width: 1))
      ),
      child: Row(
        children: [
          Container(height: 15, width: 3, color: AppStyles.primaryColorDarker,),
          const SizedBox(width: 15),
          Text("$exercisesLength exercises", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.blueGrey[900]),),
          const SizedBox(width: 20),
          Text(
            "${Utils.formatSecsToMins(ExerciseConsts.exerciseTime*exercisesLength)} minutes",
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.blueGrey[900]),),
        ],
      ),
    );
  }
}
