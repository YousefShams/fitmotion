import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/components/page_transition.dart';
import 'package:fitmotion/shared/components/wavy_title.dart';
import 'package:fitmotion/shared/constants/privacy_policy_text.dart';
import 'package:fitmotion/view/profile_view/profile_pages/credits/credits_page.dart';
import 'package:flutter/material.dart';

import '../../../../shared/components/policies_screen.dart';
import '../../profile_page_components/profile_page_body.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitmotionAppBarWithBack(context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WavyTitle(title: "About"),
          const SizedBox(height: 50),
          ProfileMenuWidget(title: privacyPolicyTitle, icon: Icons.lock_rounded,
            onPress: () { Navigator.push(context, PageTransition(const PolicyScreen(title: privacyPolicyTitle, text:privacyPolicyText))); },),
          ProfileMenuWidget(title: 'Credits', icon: Icons.star,
            onPress: () { Navigator.push(context, PageTransition(const CreditsPage())); },),

        ],
      ),
    );
  }
}
