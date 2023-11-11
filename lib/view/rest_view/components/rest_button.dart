import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class RestButton extends StatelessWidget {
  final Function onPressed;
  final String text;
  final Color color;
  final Color textColor;
  const RestButton({Key? key, required this.onPressed, required this.text, required this.color, required this.textColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: (){ onPressed(); },
      elevation: 0,
      splashColor: AppStyles.primaryColor.withOpacity(0.5),
      shape: const StadiumBorder(),
      color: color,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 20),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700,color: textColor),
        ),
      ),
    );
  }
}
