import 'package:fitmotion/shared/components/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../model/activity_model.dart';
import '../services/ad_manager.dart';
import 'exercise_list_bar.dart';
import 'exercise_list_button.dart';
import 'exercise_list_items_list.dart';
import 'exercise_list_no_poses.dart';
import 'exercise_list_title.dart';

class ExerciseListScreen extends StatefulWidget {

  final List<Activity> exercises;
  final Function onStartPressed;
  final int seconds;
  final bool isRecommendedList;
  final String title;

  const ExerciseListScreen({Key? key, required this.exercises,
    required this.onStartPressed, required this.seconds,
    required this.isRecommendedList, required this.title}) : super(key: key);

  @override
  State<ExerciseListScreen> createState() => _ExerciseListScreenState();
}

class _ExerciseListScreenState extends State<ExerciseListScreen> {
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
  }

  @override
  Widget build(BuildContext context) {
    final noPoses = widget.exercises.isEmpty;
    return Visibility(
      visible: !isLoading,
      replacement: const Scaffold(body: LoadingScreen(),),
      child: Scaffold(
        appBar: FitmotionAppBarWithBack(context),
        bottomNavigationBar: (!noPoses) ? ExerciseListButton(onPressed: widget.onStartPressed) : null,
        body: Column(
          children: [
            ExerciseListTitle(title: widget.title),
            (!noPoses)
                ? ExerciseListBar(exercisesSeconds: widget.seconds, exercisesLength: widget.exercises.length)
                : const SizedBox.shrink(),
            (!noPoses) ? ExerciseListItemsView(poses: widget.exercises) : const SizedBox.shrink(),
            (noPoses)  ? ExerciseListNoPoses(isRecommendedList: widget.isRecommendedList) : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
