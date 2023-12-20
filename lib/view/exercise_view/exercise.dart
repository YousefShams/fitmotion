// ignore_for_file: use_build_context_synchronously
import 'package:fitmotion/view/exercise_view/components/exercise_top.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_bloc.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_camera_with_landmarks.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_timer.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_background.dart';
import 'package:fitmotion/view_model/exercise_view_model/exercise_cubit.dart';
import '../../model/activity_model.dart';
import 'components/exercise_animation_guide.dart';
import 'components/exercise_camera_guide.dart';
import 'components/exercise_skip.dart';


class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({Key? key}) : super(key: key);

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

//here the exercise screen implements or extends abstract class that has a method we will override
class _ExerciseScreenState extends State<ExerciseScreen> with WidgetsBindingObserver {
  ExerciseCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final Activity pose = ModalRoute.of(context)!.settings.arguments as Activity;
    return ExerciseBloc(
      pose: pose,
      builder: (cubit) {
        final aspectRatio = cubit.frameDimensions["width"]!/ cubit.frameDimensions["height"]!;
        cubit = cubit;
        return Stack(
          children: [
            const ExerciseBackground(),
            ExerciseCameraWithLandmarks(aspectRatio: aspectRatio, cubit: cubit),
            ExerciseButtons(onSkip: () { cubit.onExerciseFinish(context); },
              onRotate: () { cubit.rotateCamera(context); }, onMusicNext: cubit.skipCurrentMusic,),
            // ExerciseDetails(poseName: pose.name, poseTime: pose.length, poseType: pose.getType(),
            //     inRecommended: cubit.inRecommended, onSkip: (){cubit.onExerciseFinish(context);},),
            ExerciseAnimationGuide(visible: cubit.guideVisible, imgPath: pose.imageUrl),
            ExerciseCameraGuide(visible: cubit.guideVisible,
                aspectRatio: aspectRatio, cubit: cubit),
            ExerciseTop(currentScore: cubit.currentScore, currentLength: cubit.currExerciseCounter,
                imgUrl: pose.imageUrl, poseLength: cubit.exercise.length.toDouble()),
            ExerciseTimer(max: cubit.initTimerSecs.toDouble(), value: cubit.initTimerCounter.toDouble(),
                visible: !cubit.isInitTimerDone, countdownTime: cubit.initTimerSecs),
          ],
        );
      },
    );
  }


  //this is the overridden method that makes us do actions when the app state changes
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    //when the user minimizes the app, the state becomes paused
    //so we check here if the state of the app is paused, then navigate back when we open the app again
    if(state == AppLifecycleState.paused) {
      await cubit?.close();
      Navigator.pop(context);
    }
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    cubit?.close();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
      SystemUiOverlay.bottom, SystemUiOverlay.top,
    ]);
    super.dispose();
  }
}
