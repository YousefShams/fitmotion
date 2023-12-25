import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/shared/components/wavy_title.dart';
import 'package:fitmotion/view/profile_view/profile_pages/progress/default_progress_container.dart';
import 'package:fitmotion/view/profile_view/profile_pages/progress/exercise_chart.dart';
import 'package:fitmotion/view/profile_view/profile_pages/progress/weight_chart.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../../shared/components/loading_screen.dart';
import '../../../../shared/components/progress_data.dart';
import '../../../../shared/services/ad_manager.dart';
import '../../../../view_model/profile_view_model/profile_cubit.dart';
import '../../../../view_model/profile_view_model/profile_states.dart';
import 'accuracy.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage( {Key? key}) : super(key: key);

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  InterstitialAd? _interstitialAd;
  bool isAdLoading = true;

  void loadAd() {
    InterstitialAd.load(
        adUnitId: AdManager.interstitialAdUnitID,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            debugPrint('$ad loaded.');
            _interstitialAd = ad;
            setState(() { isAdLoading = false; });
            _interstitialAd?.show();
            ad.fullScreenContentCallback = FullScreenContentCallback(
                onAdImpression: (ad) {},
                onAdFailedToShowFullScreenContent: (ad, err) {
                  ad.dispose();
                  setState(() { isAdLoading = false; });
                },
                onAdDismissedFullScreenContent: (ad) {
                  ad.dispose();
                }
            );
          },
          onAdFailedToLoad: (LoadAdError error) {
            setState(() { isAdLoading = false; });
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
    return  BlocProvider(create: (BuildContext context)=> ProfileCubit(
        UserRepository(LocalApi(),RemoteApi()))..getUser()..getChartTrackers(),
      child:  BlocBuilder<ProfileCubit,ProfileStates>(
        builder: (context, state){
          ProfileCubit cubit = ProfileCubit.get(context); //call object from bloc
          if(state is ProfileLoadingState || isAdLoading) { return const LoadingScreen(); }
          else {
            return Scaffold(
              appBar: FitmotionAppBarWithBack(context),
              backgroundColor: Colors.grey[50],
              body: SingleChildScrollView(
                child: Column(
                    children: [
                      const WavyTitle(title: "Progress"),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0,0,0,25),
                        child: Column(
                          children: [
                            UserAccuracy(accuracy: cubit.user.accuracy),
                            DefaultAnimationWidget(
                              offsetStartX: 25,
                              child: ProgressContainer(
                                margin : const EdgeInsets.fromLTRB(10,20,10,0),
                                child: Column(
                                  children: [
                                    UserLevel(
                                      icon: Icons.leaderboard,
                                      level:cubit.user.level.toDouble(),
                                      text: 'Fit Level',
                                    ),
                                    const SizedBox(height: 30),
                                    TimeSpent(
                                      icon: Icons.access_time_rounded,
                                      duration: cubit.user.secondsSpent,
                                      text: 'Time Spent',
                                    ),
                                    const SizedBox(height: 30),
                                    Calories(
                                      icon: Icons.light_mode_outlined,
                                      text: 'Calories Burnt',
                                      secondsSpent: cubit.user.calories,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      ExerciseChart(
                        data: cubit.trackers,
                        maxValue: cubit.maxYValueChart.toDouble()
                      ),
                      WeightChart(
                        data: cubit.user.weights,
                        maxValue: (cubit.user.weights.isEmpty)
                            ? 200.0
                            : cubit.user.weights.map((e) => e.weight).max.toDouble(),
                        controller: cubit.weightController,
                        onWeightSubmit: cubit.submitNewWeight,
                      ),
                      const SizedBox(height: 20)
                    ]
                ),
              )
            );
          }

        },
      ),
    );
  }
}


