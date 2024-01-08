import 'package:fitmotion/main.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../shared/services/ad_manager.dart';

class RewardedAdScreen extends StatefulWidget {
  final VoidCallback onRewarding;
  const RewardedAdScreen({Key? key, required this.onRewarding}) : super(key: key);

  @override
  State<RewardedAdScreen> createState() => _RewardedAdScreenState();
}

class _RewardedAdScreenState extends State<RewardedAdScreen> {
  RewardedAd? _rewardedAd;
  bool isLoadingRewarded = true;

  void loadRewardedAd() {
    RewardedAd.load(
        adUnitId: AdManager.rewardedAdUnitID,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            debugPrint('$ad loaded.');
            _rewardedAd = ad;
            setState(() { isLoadingRewarded = false; });
            _rewardedAd?.show(onUserEarnedReward: (ad, reward) {
              widget.onRewarding();
            });
            ad.fullScreenContentCallback = FullScreenContentCallback(
              onAdFailedToShowFullScreenContent: (ad, err) {
                ad.dispose();
                Navigator.pop(context);
              },
              onAdDismissedFullScreenContent: (ad) {
                ad.dispose();
              }
            );
          },
          // Called when an ad request failed.
          onAdFailedToLoad: (LoadAdError error) async {
            final isConnected = await Utils.isConnected();
            if(!isConnected) {
              Utils.showToastMessage(AppStrings.adLoadFailed);
              navigatorKey.currentState?.pop();
            }
            else {
              widget.onRewarding();
            }
          },
        ));
  }


  @override
  void initState() {
    super.initState();
    loadRewardedAd();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Visibility(
        visible: isLoadingRewarded,
        child: const LoadingScreen(),
      ),
    );
  }
}
