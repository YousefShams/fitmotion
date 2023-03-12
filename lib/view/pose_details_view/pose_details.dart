import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class PoseDetailsScreen extends StatelessWidget {
  const PoseDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Activity pose = ModalRoute.of(context)!.settings.arguments as Activity;
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(pose.name, style: AppStyles.infoMessageStyle()),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(pose.side ? AppStrings.sideCamera : AppStrings.faceCamera, textAlign: TextAlign.center,
                  style: AppStyles.infoMessageStyle(size: 12)),
            ),
            const SizedBox(height: 40),
            (!pose.imageUrl.contains("json")) ? Image.asset(pose.imageUrl , height: 200) :
            Lottie.asset(pose.imageUrl, height: 200),
            const SizedBox(height: 40),
            DefaultButton(text: "Exercise", onPressed: (){
              Navigator.pushReplacementNamed(context, AppRoutes.exerciseRoute, arguments: pose);
            })
          ],
        ),
      ),
    );
  }
}
