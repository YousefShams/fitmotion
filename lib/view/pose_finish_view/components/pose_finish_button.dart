import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/default_button.dart';

class PoseFinishButton extends StatelessWidget {
  final VoidCallback onPressed;
  const PoseFinishButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10,0,10,20),
        child: DefaultButton(text: "Done", onPressed: onPressed, size: 20, bellSound: true),
      ),
    );
  }
}
