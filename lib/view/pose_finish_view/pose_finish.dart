import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/view/pose_finish_view/components/pose_finish_accuracy.dart';
import 'package:fitmotion/view/pose_finish_view/components/pose_finish_button.dart';
import 'package:fitmotion/view/pose_finish_view/components/pose_finish_details.dart';
import 'package:fitmotion/view/pose_finish_view/components/pose_finish_top.dart';
import 'package:fitmotion/view_model/pose_finish_view_model/pose_finish_view_model.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../repository/calculator_repository.dart';
import '../../shared/services/ad_manager.dart';
import 'components/pose_finish_report_button.dart';


class PoseFinishScreen extends StatefulWidget {
  const PoseFinishScreen({Key? key}) : super(key: key);

  @override
  State<PoseFinishScreen> createState() => _PoseFinishScreenState();
}

class _PoseFinishScreenState extends State<PoseFinishScreen> {
  final confController = ConfettiController(duration: const Duration(seconds: 6));
  final viewModel = PoseFinishViewModel(UserRepository(LocalApi(), RemoteApi()), CalculatorRepository());
  InterstitialAd? _interstitialAd;
  bool isLoading = true;

  void loadAd() {
    InterstitialAd.load(
        adUnitId: AdManager.interstitialAdUnitID,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            debugPrint('$ad loaded.');
            _interstitialAd = ad;
            setState(() { isLoading = false; });
            _interstitialAd?.show();
            ad.fullScreenContentCallback = FullScreenContentCallback(
                onAdImpression: (ad) {},
                onAdFailedToShowFullScreenContent: (ad, err) {
                  ad.dispose();
                  setState(() { isLoading = false; });
                },
                onAdDismissedFullScreenContent: (ad) {
                  ad.dispose();
                }
            );
          },
          onAdFailedToLoad: (LoadAdError error) {
          setState(() { isLoading = false; });
        },
        ));
  }


  @override
  void initState() {
    super.initState();
    loadAd();
    confController.play();
    viewModel.sendStats();
  }


  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: !isLoading,
      replacement: const LoadingScreen(),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Scaffold(
            appBar: FitmotionAppBarWithBack(context),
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
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    confController.dispose();
  }
}
