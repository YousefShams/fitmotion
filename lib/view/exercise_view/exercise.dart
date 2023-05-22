// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';
import 'package:onboarding/view/exercise_view/components/exercise_camera_with_landmarks.dart';
import 'package:onboarding/view/exercise_view/components/exercise_timer.dart';
import 'package:onboarding/view/exercise_view/components/exercise_top.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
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
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return ExerciseBloc(
      pose: pose,
      builder: (cubit) {
        cubit = cubit;
        return Stack(
          children: [
            ExerciseTop(currentScore: cubit.currentScore, currentLength: cubit.exerciseCounter, imgUrl: pose.imageUrl, poseLength: cubit.exercise.length.toDouble()),
            ExerciseCameraWithLandmarks(width: cubit.frameDimensions["width"]!, height: cubit.frameDimensions["height"]!, cubit: cubit),
            ExerciseSkip(onSkip: () { cubit.onExerciseFinish(context); }),
            // ExerciseDetails(poseName: pose.name, poseTime: pose.length, poseType: pose.getType(),
            //     inRecommended: cubit.inRecommended, onSkip: (){cubit.onExerciseFinish(context);},),
            ExerciseTimer(max: cubit.initTimerSecs.toDouble(), value: cubit.initTimerCounter.toDouble(),
              visible: !cubit.isInitTimerDone, countdownTime: cubit.initTimerSecs),
            ExerciseAnimationGuide(visible: cubit.guideVisible, imgPath: pose.imageUrl),
            ExerciseCameraGuide(visible: cubit.guideVisible, width: width, height: height, cubit: cubit)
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
