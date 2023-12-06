import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/assets_data.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.maxFinite,
      child: Center(
        child: Lottie.asset(AssetsData.loadingAnimation, width: double.maxFinite),//Lottie.asset(AssetsData.loadingAnimation),
      ),
    );
  }
}