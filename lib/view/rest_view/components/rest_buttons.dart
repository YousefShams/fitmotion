import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import 'package:onboarding/view/rest_view/components/rest_button.dart';

class RestButtons extends StatelessWidget {
  final Function onAddPressed;
  final Function onSkipPressed;
  final int timeAddFactor;
  const RestButtons({Key? key, required this.onAddPressed, required this.onSkipPressed, required this.timeAddFactor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const white = Colors.white;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RestButton(onPressed: (){onAddPressed();}, text: "+${timeAddFactor}s",
            color: white.withOpacity(0.54), textColor: white),
        const SizedBox(width: 20),
        RestButton(onPressed: (){onSkipPressed();}, text: "Skip", color: Colors.white, textColor: AppStyles.restScreenColor,),
      ],
    );
  }
}
