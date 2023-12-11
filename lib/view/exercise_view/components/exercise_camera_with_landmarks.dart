import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/view_model/exercise_view_model/exercise_cubit.dart';
import 'exercise_camera.dart';

class ExerciseCameraWithLandmarks extends StatelessWidget {
  final double aspectRatio;
  final ExerciseCubit cubit;
  final double sizingFactor;
  const ExerciseCameraWithLandmarks({Key? key, required this.aspectRatio,
    required this.cubit, this.sizingFactor=1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ExerciseCameraView(cubit.camController,sizingFactor, aspectRatio)),
              ...cubit.landmarksLineWidgets,
              ...cubit.landmarksCircleWidgets,
              Align(
                alignment: Alignment.topRight,
                child: Visibility(
                  visible: cubit.animationVisible,
                  child: Lottie.asset(AssetsData.scoreIncreaseImage,width:200),
                ),
              )
            ],
          )
      ),
    );
  }
}
