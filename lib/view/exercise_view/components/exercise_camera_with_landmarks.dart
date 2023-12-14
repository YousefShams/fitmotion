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
              ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: ExerciseCameraView(cubit.camController,
                      sizingFactor, height, width)
              ),
              ...cubit.landmarksLineWidgets,
              ...cubit.landmarksCircleWidgets,
              Visibility(
                visible: cubit.isDoneSuccess,
                child: Container(
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Lottie.asset(AssetsData.success, height: height,
                      frameRate: FrameRate(60), repeat: false),
                ),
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
