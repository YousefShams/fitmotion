import 'package:flutter/material.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';

import '../../../shared/styles/AppStyles.dart';
import 'exercise_camera_with_landmarks.dart';

class ExerciseCameraGuide extends StatelessWidget {
  final bool visible;
  final double width;
  final double height;
  final ExerciseCubit cubit;
  const ExerciseCameraGuide({Key? key, required this.width, required this.height, required this.cubit, required this.visible}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: AnimatedCrossFade(
        crossFadeState: visible ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        duration: const Duration(milliseconds: 500),
        alignment: Alignment.center,
        firstCurve: Curves.easeInOut,
        secondCurve: Curves.easeInOut,
        sizeCurve: Curves.easeInOut,
        firstChild: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
              alignment: Alignment.bottomRight,
              width: width/cubit.guideScreenFactor, height: height/cubit.guideScreenFactor,
              decoration: BoxDecoration(
                  border: Border.all(color: AppStyles.primaryColorDarker, width: 3)
              ),
              child: ExerciseCameraWithLandmarks(width: width/cubit.guideScreenFactor, height: height/cubit.guideScreenFactor, cubit: cubit))
        ),
        secondChild: const SizedBox.shrink(),
      ),
    );
  }
}
