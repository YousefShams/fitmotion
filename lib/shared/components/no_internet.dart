import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../constants/assets_data.dart';
import 'default_button.dart';

class NoInternetScreen extends StatelessWidget {
  final VoidCallback onPressed;
  const NoInternetScreen(this.onPressed,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double stackHeight = 250;
    final h = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(20,20,20,h*0.15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset(
              AssetsData.noInternetAnimation,
              height: stackHeight,
              frameRate: FrameRate(45),
            ),
            const SizedBox(width: double.infinity,),
            Text("No Internet Connection", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: Colors.blueGrey[700]),),
            const SizedBox(height: 35),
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