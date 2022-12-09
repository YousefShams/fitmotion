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
              progressColor: Colors.white,
              startAngle: 270.0,
              backgroundColor: Colors.black38,
              percent: 0.7,
              center: const Text('70.0%',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w200,
                color:Colors.black,
              )
              ),

                ),

          )
    );
  }

}
