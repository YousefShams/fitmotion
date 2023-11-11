import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/default_button.dart';

class SignupButton extends StatelessWidget {
  final VoidCallback pressedEvent;
  const SignupButton(this.pressedEvent ,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(child: DefaultButton(text: "Signup", size: 23, elevation: 9, onPressed:pressedEvent ));
  }
}