import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_accuracy.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_button.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_details.dart';
import 'package:onboarding/view/pose_finish_view/components/pose_finish_top.dart';
import 'package:onboarding/view_model/pose_finish_view_model/pose_finish_view_model.dart';
import '../../repository/calculator_repository.dart';
import 'components/pose_finish_report_button.dart';


class PoseFinishScreen extends StatefulWidget {
  const PoseFinishScreen({Key? key}) : super(key: key);

  @override
  State<PoseFinishScreen> createState() => _PoseFinishScreenState();
}

class _PoseFinishScreenState extends State<PoseFinishScreen> {
  final confController = ConfettiController(duration: const Duration(seconds: 6));
  final viewModel = PoseFinishViewModel(UserRepository(LocalApi(), RemoteApi()), CalculatorRepository());

  @override
  void initState() {
    super.initState();
    confController.play();
    viewModel.sendStats();
  }


  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          appBar: FitkitAppBarWithBack(context),
          body: Column(
            children: [
              PoseFinishTop(
                celebrateTitle: viewModel.getCelebrationTitle(),
                animPath: viewModel.getExerciseFinishAsset()
              ),
              PoseFinishPercentage(
                title: viewModel.getPercentageTitle(),
                percentage : viewModel.accuracy.toDouble(),
                valueString : viewModel.getValueString()
              ),
              PoseFinishDetails(
                exercisesLength: viewModel.poses.length,
                time: viewModel.getTimePerformed(),
                timeTitle : viewModel.getTimePerformedTitle()
              ),
              const Spacer(),
              Row(
                children: [
                  PoseFinishReportButton(onPressed: (){Navigator.pushNamed(context, AppRoutes.coachReportRoute);}),
                  PoseFinishButton(onPressed: (){Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainRoute, (route) => false,);})
                ],
              )
            ],
          ),
        ),
        Visibility(
          visible: viewModel.shouldCelebrate(),
          child: ConfettiWidget(
            confettiController: confController,
            blastDirection: -pi/2,
            emissionFrequency: 0.02,
            gravity: 0.1,
          ),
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
