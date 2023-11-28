import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class SignupAgeSlider extends StatelessWidget {
  final double value;
  final Function changeEvent;

  const SignupAgeSlider(this.value, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0,0,0,25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Age"),
            const SizedBox(height: 5),
            SliderTheme(
              data: const SliderThemeData(),
              child: Slider(
                value: value,
                activeColor: AppStyles.primaryColor,
                thumbColor: Colors.blue,
                min: 5,
                max: 100,
                divisions: 95,
                label: value.round().toString(),
                onChanged: (value) {
                  changeEvent(value);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}