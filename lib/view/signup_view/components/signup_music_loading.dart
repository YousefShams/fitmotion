import 'dart:async';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:percent_indicator/percent_indicator.dart';

class SignupMusicLoading extends StatefulWidget {
  final double downloadPercentage;
  final DateTime? loadingStartTime;
  const SignupMusicLoading({Key? key, required this.downloadPercentage,
    required this.loadingStartTime}) : super(key: key);

  @override
  State<SignupMusicLoading> createState() => _SignupMusicLoadingState();
}

class _SignupMusicLoadingState extends State<SignupMusicLoading> {

  final showLongLoadingTextAfterSeconds = 25;


  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: showLongLoadingTextAfterSeconds),
            (){ if(context.mounted) setState(() {}); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 120.0,
              lineWidth: 27.0,
              animation: true,
              animateFromLastPercent: true,
              percent: widget.downloadPercentage,
              center: Text(
                "${(widget.downloadPercentage*100).round()}%",
                style: const TextStyle(fontWeight: FontWeight.w700,
                    fontSize: 38.0),
              ),
              backgroundColor: Colors.blueGrey.shade100,
              circularStrokeCap: CircularStrokeCap.round,
              linearGradient: const LinearGradient(colors: [AppStyles.primaryColor,AppStyles.primaryColorDark]),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    "Preparing your plans", textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21.0),
                  ),
                  const SizedBox(width: 5),
                  Lottie.asset(AssetsData.starAnimation, height: 50),
                  const SizedBox(width: 5),
                  (widget.loadingStartTime==null)
                      ? const SizedBox.shrink()
                      : Visibility(
                         visible: DateTime.now().difference(widget.loadingStartTime!)
                             .inSeconds > showLongLoadingTextAfterSeconds,
                         child: const Text(
                           "Please wait as this may take a few minutes", textAlign: TextAlign.center,
                           style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14.0, color: Colors.blueGrey),
                         ),
                      ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
