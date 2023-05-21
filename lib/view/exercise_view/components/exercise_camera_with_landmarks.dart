import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';

import 'exercise_camera.dart';

class ExerciseCameraWithLandmarks extends StatelessWidget {
  final double width;
  final double height;
  final ExerciseCubit cubit;
  const ExerciseCameraWithLandmarks({Key? key, required this.width, required this.height, required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width, height: height,
      child: Stack(
        children: [
          ExerciseCameraView(cubit.camController, height, width),
          ...cubit.landmarksLineWidgets,
          ...cubit.landmarksCircleWidgets,
          Align(
            alignment: Alignment.topCenter,
            child: Visibility(
              visible: cubit.animationVisible,
              child: Lottie.asset(AssetsData.scoreIncreaseImage, width: 100)
            ),
          )
        ],
      ),
    );
  }
}
