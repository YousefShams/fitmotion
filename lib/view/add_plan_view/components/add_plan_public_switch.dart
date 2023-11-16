import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_strings.dart';

class AddPlanPublicSwitch extends StatelessWidget {
  final Function(bool)? onToggle;
  final bool public;

  const AddPlanPublicSwitch({Key? key, required this.onToggle,
    required this.public}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(width: 13),
          const Text(AppStrings.public),
          const SizedBox(width: 20),
          Switch(value: public, onChanged: onToggle)
        ],
      ),
    );
  }
}
