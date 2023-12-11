import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_button.dart';

import '../../../shared/styles/app_styles.dart';

class PoseFinishReportButton extends StatelessWidget {
  final VoidCallback onPressed;
  const PoseFinishReportButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10,0,10,20),
        child: DefaultButton(
          text: "Report", onPressed: onPressed,
          size: 20,
          color: AppStyles.primaryColorDark,
        ),
      ),
    );
  }
}
