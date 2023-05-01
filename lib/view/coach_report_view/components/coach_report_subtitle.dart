import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachReportSubtitle extends StatelessWidget {
  final String subtitle;
  final Function? onPressed;
  final IconData? icon;
  const CoachReportSubtitle({Key? key, required this.subtitle, this.onPressed, this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          (onPressed!=null && icon!=null) ? FloatingActionButton(
            onPressed: (){ onPressed!(); },
            mini: true,
            child: Icon(icon!, color: Colors.white),
          ) : const SizedBox.shrink()
        ],
      ),
    );
  }
}
