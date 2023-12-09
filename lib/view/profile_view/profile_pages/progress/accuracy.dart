import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/components/default_animation.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/default_progress_container.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

final  gradientColors=List<Color>.from([
  Colors.purple[500],
  Colors.deepPurple.shade400,
  Colors.deepPurple.shade300,
  Colors.greenAccent



]);
class UserAccuracy extends StatelessWidget {
  final int accuracy;
  const UserAccuracy({Key? key, required this.accuracy}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultAnimationWidget(
      offsetStartY: 35,
      translationMs: 700,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Lottie.asset(AssetsData.accuracyCircle,
              width: 210, frameRate: FrameRate(60)),
          // Positioned.fill(
          //   child: ClipRect(
          //     child: BackdropFilter(
          //       filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
          //       child: const SizedBox(),
          //     ),
          //   ),
          // ),
          ProgressContainer(
            width: 190,
            shape: BoxShape.circle,
            child: ShaderMask(
              shaderCallback: (rect)=>LinearGradient(
                colors: gradientColors,
                begin: Alignment.topCenter,
              ).createShader(rect),
              child: CircularPercentIndicator(
                radius: 80,
                lineWidth: 15,
                animation: true,
                animationDuration: 1000,
                progressColor: Colors.white,
                startAngle: 270.0,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: Colors.black12,
                percent:accuracy/100,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('$accuracy%', textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color:Colors.blueGrey[100],
                        )
                    ),
                    const Text('Accuracy', textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppStyles.primaryColor,
                        )
                    )
                  ],
                ),

              ),

            ),
          )
        ],
      ),
    );
  }

}
