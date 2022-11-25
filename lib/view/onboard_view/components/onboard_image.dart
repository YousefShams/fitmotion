import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../view_model/onboard_view_model/onboard_cubit.dart';


class OnBoardImage extends StatelessWidget {
  final int index;
  final OnboardCubit cubit;
  const OnBoardImage(this.index, this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
        children:  [
          Align(
            alignment: Alignment.center,
            child: Lottie.asset(
                cubit.onBoard[index]["image"].toString(),
                frameRate: FrameRate(45),
                fit: BoxFit.cover,
                onLoaded: (_) {
                  cubit.animationOnLoadedEvent(index);
                },
                height: 280
            ),
          ),
          AnimatedOpacity(
            opacity: cubit.currentOpacity[index],
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            child: Container(
              color: Colors.white,
              height: 280,
            ),
          ),
        ]

    );
  }
}
