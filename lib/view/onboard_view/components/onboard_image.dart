import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../view_model/onboard_view_model/onboard_cubit.dart';

class OnBoardImage extends StatelessWidget {
  final int index;
  final OnboardCubit cubit;
  const OnBoardImage(this.index, this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = 280;
    return Center(
      child: AnimatedCrossFade(
          firstChild: Lottie.asset(
              cubit.onBoard[index]["image"].toString(),
              frameRate: FrameRate(45),
              animate: true,
              fit: BoxFit.cover,
              onLoaded: (_) {
                cubit.animationOnLoadedEvent(index);
              },
              height: height
          ),
          secondChild: Container(height: height),
          crossFadeState: cubit.isLoaded[index] ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: const Duration(seconds: 1),
          firstCurve: Curves.easeInOut,
          secondCurve: Curves.easeInOut,
      ),
    );
  }
}
