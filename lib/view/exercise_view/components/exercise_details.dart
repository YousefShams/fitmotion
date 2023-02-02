import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ExerciseDetails extends StatelessWidget {
  final String poseName;
  final int poseTime;
  const ExerciseDetails({Key? key, required this.poseName, required this.poseTime}) : super(key: key);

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
            height: h*(1/5.3),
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
                Text("$poseTime seconds", style: timeStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
