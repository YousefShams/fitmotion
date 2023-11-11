


import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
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
                      fontSize: 16,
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
