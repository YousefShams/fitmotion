import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../shared/constants/assets_data.dart';

class LoginLogo extends StatelessWidget {
  const LoginLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Lottie.asset(AssetsData.loginImage,frameRate: FrameRate(45), height: 250),
    );
  }
}
