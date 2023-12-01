import 'package:flutter/material.dart';

import '../../../shared/styles/app_styles.dart';

class CoachReportVerticalDivider extends StatelessWidget {
  const CoachReportVerticalDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: AppStyles.primaryColor.withOpacity(0.5),
      width: 2, height: 35,
    );
  }
}
