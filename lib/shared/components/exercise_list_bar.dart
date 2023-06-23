import 'package:flutter/material.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

import 'instructions_guide.dart';

class ExerciseListBar extends StatelessWidget {
  final int exercisesLength;
  final int exercisesSeconds;
  const ExerciseListBar({Key? key, required this.exercisesSeconds, required this.exercisesLength}) : super(key: key);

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
            "${Utils.formatSecsToMins(exercisesSeconds)} minutes",
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.blueGrey[900]),),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: TextButton(
                onPressed: (){
                  showModalBottomSheet(context: context, builder: (context)=>const InstructionsGuide(), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))));
                },
                child: const Text(
                  "Instructions",
                  style: TextStyle(color: AppStyles.primaryColorDarker, fontSize: 11),
                )
            ),
          )
        ],
      ),
    );
  }
}
