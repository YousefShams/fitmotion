import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/default_button.dart';

class PoseFinishButton extends StatelessWidget {
  final VoidCallback onPressed;
  const PoseFinishButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pw = MediaQuery.of(context).size.width * 0.1;
    return Padding(
      padding: EdgeInsets.fromLTRB(pw,0,pw,20),
      child: DefaultButton(text: "Done", onPressed: onPressed, expanded: true, size: 20,),
    );
  }
}
