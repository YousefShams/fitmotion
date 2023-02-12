import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/page_title.dart';

class PoseFinishScreen extends StatelessWidget {
  const PoseFinishScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBar(),
      body: const Center(child: PageTitle("Pose Finish Screen"),),
    );
  }
}
