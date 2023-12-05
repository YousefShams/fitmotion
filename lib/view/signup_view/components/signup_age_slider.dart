import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import '../../../shared/styles/app_styles.dart';

class SignupAgeSlider extends StatelessWidget {
  final double value;
  final Function changeEvent;

  const SignupAgeSlider(this.value, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,0,0,20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageTitle("Age", topPadding: 0),
          const SizedBox(height: 10),
          SliderTheme(
            data: const SliderThemeData(trackHeight: 10),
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
    );
  }
}