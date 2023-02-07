import 'package:flutter/material.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';
import 'package:onboarding/view/exercise_view/components/exercise_camera_with_landmarks.dart';
import 'package:onboarding/view/exercise_view/components/exercise_details.dart';
import 'package:onboarding/view/exercise_view/components/exercise_pose_image.dart';
import 'package:onboarding/view/exercise_view/components/exercise_score.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
import '../../model/activity_model.dart';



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
            ExerciseCameraWithLandmarks(width: width, height: height, cubit: cubit),
            ExerciseScore(score: cubit.currentScore),
            ExercisePoseImage(imgPath: pose.imageUrl),
            ExerciseDetails(poseName: pose.name, poseTime: 30)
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
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
