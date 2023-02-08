import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/progress_indicator.dart';

class ExerciseTimer extends StatelessWidget {
  final double max;
  final int countdownTime;
  final double value;
  final bool visible;
  const ExerciseTimer({Key? key, required this.max, required this.value, required this.visible, required this.countdownTime}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: Align(
        alignment: Alignment.center,
        child: Material(
          color: Colors.black.withOpacity(0.95),
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Exercise is starting in $countdownTime seconds", textAlign: TextAlign.center,
                    style:const TextStyle(color:Colors.white,fontWeight: FontWeight.w700, fontSize: 20) ),
                const SizedBox(height: 35),
                ProgressIndicatorWidget(
                  title: "Exercise is starting",
                  maxValue: max, value: value, width: 0.06, fontSize: 20,
                  isTitle: false,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
