import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

final  gradientColors=List<Color>.from([
  Colors.purple[500],
  Colors.deepPurple.shade400,
  Colors.deepPurple.shade300,
  Colors.greenAccent



]);
class UserLevel extends StatelessWidget {
  const UserLevel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Your Level",
          style:AppStyles.text(context),
          ),
          
      ]
    );
  }

}
