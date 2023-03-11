import 'package:flutter/material.dart';
import 'package:onboarding/model/activity_type_enum.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

import 'exercise_skip.dart';

class ExerciseDetails extends StatelessWidget {
  final String poseName;
  final int poseTime;
  final ActivityType poseType;
  final bool inRecommended;
  final VoidCallback onSkip;
  const ExerciseDetails({Key? key, required this.poseName, required this.poseTime, required this.poseType, required this.inRecommended, required this.onSkip}) : super(key: key);

  String getLengthTypeText() {
    if(poseType == ActivityType.yoga) return "seconds";
    return "times";
  }
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    const poseStyle = TextStyle(fontWeight: FontWeight.w700, fontSize: 32,color:AppStyles.primaryColor);
    const timeStyle = TextStyle(fontWeight: FontWeight.w700, fontSize: 22, color: Colors.white);

    return Positioned.fill(
      bottom: -5,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: double.infinity,
            height: h*0.25,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(38), topRight: Radius.circular(38),),
                color: Colors.black.withOpacity(0.7),
                border: Border.all(color: AppStyles.primaryColor, width: 3)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(poseName, style: poseStyle),
                const SizedBox(height: 12),
                Text("$poseTime ${getLengthTypeText()}", style: timeStyle),
                const SizedBox(height: 12),
                ExerciseSkip(onSkip: onSkip),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
