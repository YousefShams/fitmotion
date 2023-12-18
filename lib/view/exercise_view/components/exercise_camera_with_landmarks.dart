import 'dart:math';

import 'package:fitmotion/view/exercise_view/components/exercise_end_success.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_game_hit_landmark.dart';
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
    final isPortrait = MediaQuery.of(context).orientation==Orientation.portrait;
    var width = isPortrait ? MediaQuery.of(context).size.width
        : MediaQuery.of(context).size.height*aspectRatio;
    var height = isPortrait ? 1/aspectRatio*width : MediaQuery.of(context).size.height;

    return Align(
      alignment: Alignment.bottomCenter,
      child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            children: [
              ExerciseCameraView(cubit.camController, sizingFactor, height, width),
              Transform.scale(
                scale: 1-min(1, cubit.landmarkCorrectRotationAngle/40)*0.3,
                child: Transform.rotate(
                  angle: cubit.landmarkCorrectRotationAngle*pi/180,
                  child: Stack(
                    fit: StackFit.expand,
                    children: cubit.landmarksLineWidgets,
                  ),
                ),
              ),
              ...List.generate(cubit.landmarksGameHitLandmarksOffsets.length,
                  (index) => ExerciseGameHitLandmark(
                      sWidth: cubit.width,
                      sHeight: cubit.height,
                      offset: cubit.landmarksGameHitLandmarksOffsets[index]
                  )
              ),
              ...cubit.landmarksCircleWidgets,
              Visibility(
                visible: cubit.isDoneSuccess, child: ExerciseEndSuccess(height: height),
              ),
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
