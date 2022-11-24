import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../constants/assets_data.dart';
import 'default_button.dart';
import 'page_title.dart';

class NoInternetScreen extends StatelessWidget {
  final VoidCallback onPressed;
  const NoInternetScreen(this.onPressed,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double stackHeight = 400;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                Container(height: stackHeight),
                Lottie.asset(
                  AssetsData.noInternetAnimation,
                  height: stackHeight,
                  frameRate: FrameRate(45),
                ),
              ],
            ),
            const SizedBox(width: double.infinity,),
            const PageTitle("No Internet Connection"),
            const SizedBox(height: 15),
            DefaultButton(
              text: "Try Again",
              onPressed: onPressed,
            )
          ],
        ),
      ),
    );
  }
}