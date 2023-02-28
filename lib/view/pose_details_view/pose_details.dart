import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../model/yoga_activity_model.dart';
import '../../../shared/components/wave_shape.dart';

class PoseDetailsScreen extends StatelessWidget {

  const PoseDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final YogaActivity pose = ModalRoute.of(context)!.settings.arguments as YogaActivity;
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: Center(
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WavyConatiner(
              child: Container(
              width: double.infinity,
              color: AppStyles.navBarColor,
              height: 90,
              padding: const EdgeInsets.only(left: 20, top: 15),
              child:Center(child: Text(pose.name, style: AppStyles.infoMessageStyle())),
            ),
            ),
            Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [
                Lottie.asset(
                    alignment:Alignment.centerRight,
                    'assets/images/background.json', animate: true,height: 300,width: 350,),
                Center(child: Image.asset(pose.imageUrl , height: 200)),
              ],
            ),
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
