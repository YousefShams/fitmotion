import 'package:fitmotion/shared/components/page_subtitle.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:flutter/material.dart';

class CreditsItem extends StatelessWidget {
  final String title;
  final String subtitle;
  const CreditsItem({Key? key, required this.title, required this.subtitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageSubtitle(subtitle: title, horizontalPadding : 0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              children: [
                Container(width: 2, height: 20, color: AppStyles.primaryColorDark),
                const SizedBox(width: 10),
                Expanded(child: Text(subtitle))
              ],
            ),
          )
        ],
      ),
    );
  }
}
