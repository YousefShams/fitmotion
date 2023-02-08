

import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

final  gradientColors=List<Color>.from([
  Colors.purple[500],
  Colors.deepPurple.shade400,
  Colors.deepPurple.shade300,
  Colors.greenAccent



]);
class UserAccuracy extends StatelessWidget {
  const UserAccuracy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Center(

        child:ShaderMask(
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
            percent: 0.7,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Accuracy', textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color:Colors.blueGrey[100],
                    )
                ),
                const Text('70%', textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      color: AppStyles.primaryColor,
                    )
                )
              ],
            ),

          ),

        )
    );
  }

}
