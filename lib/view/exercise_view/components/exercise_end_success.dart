import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../shared/constants/assets_data.dart';

class ExerciseEndSuccess extends StatelessWidget {
  final double height;
  const ExerciseEndSuccess({Key? key, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Lottie.asset(AssetsData.success, height: height,
          frameRate: FrameRate(60), repeat: false),
    );
  }
}
