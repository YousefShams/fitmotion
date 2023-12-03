import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class SignupWeightSlider extends StatelessWidget {
  final double value;
  final Function changeEvent;

  const SignupWeightSlider(this.value, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0,0,0,20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Weight"),
            const SizedBox(height: 5),
            SliderTheme(
              data: const SliderThemeData(),
              child: Slider(
                value: value,
                activeColor: AppStyles.primaryColor,
                thumbColor: Colors.blue,
                min: 30,
                max: 200,
                divisions: 170,
                label: "${value.round().toString()} KG",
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
