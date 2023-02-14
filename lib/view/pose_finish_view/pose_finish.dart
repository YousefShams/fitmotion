import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_accuracy.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_button.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_details.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_top.dart';
import 'package:onboarding/view_model/pose_finish_view_model/pose_finish_view_model.dart';

class PoseFinishScreen extends StatefulWidget {
  const PoseFinishScreen({Key? key}) : super(key: key);

  @override
  State<PoseFinishScreen> createState() => _PoseFinishScreenState();
}

class _PoseFinishScreenState extends State<PoseFinishScreen> {
  final confController = ConfettiController();
  final viewModel = PoseFinishViewModel(UserRepository(LocalApi(), RemoteApi()));

  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((_){
    //   viewModel.sendStats();
    // });
    super.initState();
    print("is Recommended: ${ExerciseVariables.isInRecommendedPoses}");
    confController.play();
    viewModel.sendStats();
  }


  @override
  Widget build(BuildContext context) {
    final posesLen = ExerciseVariables.getCurrentPoses().length;
    final accuracy = ExerciseVariables.getAccuracy();
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          appBar: FitkitAppBarWithBack(context),
          body: Column(
            children: [
              const PoseFinishTop(),
              PoseFinishAccuracy(accuracy: accuracy),
              PoseFinishDetails(
                firstTitle: "Exercises", firstValue: posesLen,
                secondTitle: "Seconds", secondValue: ExerciseConsts.exerciseTime*posesLen
              ),
              const Spacer(),
              PoseFinishButton(onPressed: (){Navigator.pushNamed(context, AppRoutes.mainRoute);})
            ],
          ),
        ),
        ConfettiWidget(
          confettiController: confController,
          blastDirection: pi/2,
          gravity: 0.1,
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    confController.dispose();
  }
}
