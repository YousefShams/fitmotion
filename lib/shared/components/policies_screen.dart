import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/page_title.dart';

class PolicyScreen extends StatelessWidget {
  final String title;
  final String text;

  const PolicyScreen({Key? key, required this.title,
    required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageTitle(title, topPadding: 13),
              const SizedBox(height: 20),
              Text(text)
            ],
          ),
        ),
      ),
    );
  }
}
