import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../../model/activity_model.dart';
import '../../../shared/enums/activity_type_enum.dart';
import '../../../shared/routes/app_routes.dart';
import '../../../shared/services/utils.dart';

class RestExerciseDetails extends StatelessWidget {
  final String exerciseName;
  final String imgPath;
  final int exerciseTime;
  final Activity pose;
  final Function onPressed;
  const RestExerciseDetails({Key? key, required this.exerciseName, required this.imgPath, required this.exerciseTime, required this.pose, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700);
    final nextStyle = TextStyle(color: Colors.white.withOpacity(0.84), fontSize: 18, fontWeight: FontWeight.w700);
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
                    Text(exerciseName, style: style),
                    const SizedBox(width: 1,),
                    IconButton(
                      onPressed: (){ onPressed(context); },
                      icon:const Icon(Icons.help_outline_outlined,size: 20,color: Colors.white,),
                    ),
                    const Spacer(),
                    (pose.calculator.getType() == ActivityType.yoga) ?
                    Text(Utils.formatSeconds(pose.length), style: style) :
                    Text("${pose.length} times", style: style),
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
                (!imgPath.contains("json")) ?
                Image.asset(imgPath, height: h*0.85,) :
                Lottie.asset(imgPath,height: h*0.85,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
