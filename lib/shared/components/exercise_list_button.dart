import 'package:flutter/material.dart';
import '../services/audio_service.dart';
import 'default_button.dart';
import '../styles/app_styles.dart';

class ExerciseListButton extends StatelessWidget {

  final Function onPressed;
  const ExerciseListButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height*0.1,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: AppStyles.greyBorderColor!, width: 2))),
      child: DefaultButton(text: "Start", expanded: true, size: 20, bellSound: true, onPressed: () {
        AudioService().playBellOnPress();
        onPressed(context);
      }),
    );
  }
}
