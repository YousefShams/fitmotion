import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class CoachReportStat extends StatelessWidget {
  final String value;
  final String title;
  const CoachReportStat({Key? key, required this.value, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 23,
                color: AppStyles.primaryColorDark),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.blueGrey, wordSpacing: 200),
          )
        ],
      ),
    );
  }
}
