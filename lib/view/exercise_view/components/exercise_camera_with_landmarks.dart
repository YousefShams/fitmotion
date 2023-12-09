import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
import 'exercise_camera.dart';

class ExerciseCameraWithLandmarks extends StatelessWidget {
  final double aspectRatio;
  final ExerciseCubit cubit;
  final double sizingFactor;
  const ExerciseCameraWithLandmarks({Key? key, required this.aspectRatio, required this.cubit, this.sizingFactor=1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width / sizingFactor;
    return Align(
      alignment: Alignment.bottomCenter,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(24),
          topRight: Radius.circular(24)),
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            children: [
              ExerciseCameraView(cubit.camController, 1/aspectRatio*w, w),
              ...cubit.landmarksLineWidgets,
              ...cubit.landmarksCircleWidgets,
              Align(
                alignment: Alignment.topRight,
                child: Visibility(
                  visible: cubit.animationVisible,
                  child: Lottie.asset(AssetsData.scoreIncreaseImage, width: 200)
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
