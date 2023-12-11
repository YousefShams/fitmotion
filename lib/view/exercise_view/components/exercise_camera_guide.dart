import 'package:flutter/material.dart';
import 'package:fitmotion/view_model/exercise_view_model/exercise_cubit.dart';
import 'exercise_camera_with_landmarks.dart';

class ExerciseCameraGuide extends StatelessWidget {
  final bool visible;
  final double aspectRatio;
  final ExerciseCubit cubit;

  const ExerciseCameraGuide({Key? key, required this.aspectRatio,
    required this.cubit, required this.visible}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Align(
      alignment: Alignment.bottomRight,
      child: AnimatedCrossFade(
        crossFadeState: visible ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        duration: const Duration(milliseconds: 500),
        alignment: Alignment.center,
        firstCurve: Curves.easeInOut,
        secondCurve: Curves.easeInOut,
        sizeCurve: Curves.easeInOut,
        firstChild: Container(
          margin: const EdgeInsets.all(20),
          alignment: Alignment.bottomRight,
          width: w/cubit.guideScreenFactor,
          height: (1/aspectRatio*(w/cubit.guideScreenFactor)),
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: ExerciseCameraWithLandmarks(aspectRatio: aspectRatio,
                cubit: cubit, sizingFactor: cubit.guideScreenFactor.toDouble()),
          ),
        ),
        secondChild: const SizedBox.shrink(),
      ),
    );
  }
}
