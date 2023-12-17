import 'dart:math';

import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:lottie/lottie.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';


class PoseFinishPercentage extends StatelessWidget {
  final String title;
  final double percentage;
  final String valueString;

  const PoseFinishPercentage({Key? key, required this.title,
    required this.percentage, required this.valueString}):super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final circleRadius = h/10.0;

    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: 0.85,
          child: Lottie.asset(AssetsData.accuracyCircle,
              height: circleRadius*2.35, frameRate: FrameRate(60)),
        ),
        SizedBox(
          width: circleRadius*2.1,
          height: circleRadius*2.1,
          child: ShaderMask(
            shaderCallback: (rect) => const LinearGradient(
              colors: [AppStyles.primaryColor, AppStyles.primaryColorDarker],
              begin: Alignment.topCenter,
            ).createShader(rect),
            child: CircularPercentIndicator(
              radius: circleRadius,
              lineWidth: 16,
              animation: true,
              animationDuration: 2000,
              progressColor: Colors.white,
              startAngle: 270.0,
              circularStrokeCap: CircularStrokeCap.round,
              backgroundColor: Colors.black12,
              percent: min(100, percentage)/100,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                      valueString, textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppStyles.primaryColor,
                      )
                  ),
                  Text(
                    title, textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.25,
                      fontWeight: FontWeight.w600,
                      color:Colors.blueGrey[100]!.withOpacity(0.8),
                    )
                  )
                ],
              ),
            ),
          ),
        ),
      ]
    );
  }
}
