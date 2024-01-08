import 'package:flutter/material.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';

class SettingSubtitle extends StatelessWidget {
  final String subtitle;
  final Color? color;
  const SettingSubtitle({Key? key, required this.subtitle, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,30,20,10),
      child: Text(subtitle, style: TextStyle(fontSize: 14,
          fontWeight: FontWeight.w500, color: (color == null)
              ? AppStyles.primaryColorDarker : color)),
    );
  }
}
