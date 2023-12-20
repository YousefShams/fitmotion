import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

class ExerciseAnimationGuide extends StatelessWidget {
  final bool visible;
  final String imgPath;
  const ExerciseAnimationGuide({Key? key,required this.visible, required this.imgPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      crossFadeState: visible ? CrossFadeState.showFirst : CrossFadeState.showSecond,
      duration: const Duration(milliseconds: 500),
      alignment: Alignment.center,
      firstCurve: Curves.easeInOut,
      secondCurve: Curves.easeInOut,
      sizeCurve: Curves.easeInOut,
      firstChild: Align(
        alignment: Alignment.center,
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          color: Colors.black.withOpacity(0.95),
          padding: const EdgeInsets.all(20),
          child: imgPath.contains("json") ?
              Lottie.asset(imgPath, width: double.infinity) :
              ((imgPath.contains('svg'))
                  ? SvgPicture.asset(imgPath, width: double.infinity)
                  : Image.asset(imgPath, width: double.infinity)
              ),
        ),
      ),
      secondChild: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
      ),
    );
  }
}
