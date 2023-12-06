import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import '../../../shared/styles/app_styles.dart';

class SignupHeightSlider extends StatelessWidget {
  final double value;
  final Function changeEvent;

  const SignupHeightSlider(this.value, this.changeEvent, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,0,0,20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageTitle("Height", topPadding: 0),
          const SizedBox(height: 10),
          SliderTheme(
            data: const SliderThemeData(trackHeight: 10),
            child: Slider(
              value: value,
              activeColor: AppStyles.primaryColor,
              thumbColor: Colors.blue,
              min: 130,
              max: 230,
              divisions: 100,
              label: "${value.round()} cm",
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