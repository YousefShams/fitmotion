import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class SettingSubtitle extends StatelessWidget {
  final String subtitle;
  const SettingSubtitle({Key? key, required this.subtitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,30,20,10),
      child: Text(subtitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppStyles.primaryColorDarker)),
    );
  }
}
