import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../model/pose_model.dart';

class PoseDetailsScreen extends StatelessWidget {
  final Pose pose;
  const PoseDetailsScreen(this.pose,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: Center(child: Text(pose.name, style: AppStyles.infoMessageStyle(),),),
    );
  }
}
