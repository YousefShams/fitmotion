import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/assets_data.dart';

import '../../../shared/styles/AppStyles.dart';

class PoseFinishTop extends StatelessWidget {
  final bool shouldCelebrate;
  const PoseFinishTop({Key? key, required this.shouldCelebrate}) : super(key: key);

  String getCongratsText() {
    if(shouldCelebrate) return "Congratulations!";
    return "Good try";
  }

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(50);
    final h = MediaQuery.of(context).size.height * 0.30;
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: h/6.5),
      height: h,
      decoration: const BoxDecoration(
        color: Color(0xFF252525),
        borderRadius: BorderRadius.only(bottomLeft: radius, bottomRight: radius),
        boxShadow: [BoxShadow(color: AppStyles.primaryColor, blurRadius: 20, offset: Offset(0, 7))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(AssetsData.cupAnimation, height: h/1.7),
          Text(getCongratsText(), style: const TextStyle(fontSize: 23,fontWeight: FontWeight.w700,color: Colors.white)),

        ],
      ),
    );
  }
}
