import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../../model/activity_model.dart';
import '../../../shared/services/utils.dart';

class RestNextExerciseDetails extends StatelessWidget {
  final String exerciseName;
  final String imgPath;
  final int exerciseTime;
  final Activity pose;
  const RestNextExerciseDetails({Key? key, required this.exerciseName, required this.imgPath, required this.exerciseTime, required this.pose}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700);
    final nextStyle = TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 19, fontWeight: FontWeight.w700);
    const radius = Radius.circular(20);
    final h = MediaQuery.of(context).size.height*0.27;
    
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child:Column(

                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Text("Next", style: nextStyle),
                  Row(children: [
                    Text(exerciseName, style: style, ),
                    const SizedBox(width: 1,),
                    IconButton(
                      onPressed: (){Navigator.pushNamed(context, AppRoutes.poseDetailsRoute,arguments: pose);},
                      icon:const Icon(Icons.help_outline_outlined,size: 25,color: Colors.white,),
                    ),
                    const Spacer(),
                    Text(Utils.formatSeconds(exerciseTime), style: style),
                  ],),
                ]),

          ),
          const SizedBox(height:2),
          Container(
            width: double.infinity,
            height: h,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: radius,
                topRight: radius,
              )
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: h/1.7,
                  width: h/1.7,
                  decoration: const BoxDecoration(
                    color: AppStyles.navBarColor,
                    shape: BoxShape.circle,
                  ),
                ),
                Image.asset(imgPath, height: h*0.85,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
