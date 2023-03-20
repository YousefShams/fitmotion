import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../model/yoga_activity_model.dart';
import '../../../shared/components/wave_shape.dart';
import '../../../view_model/workout_view_model/workout_cubit.dart';

class PoseDetailsScreen extends StatelessWidget {


  const PoseDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Map difficultyDisplay = {1 : "easy", 2:"med", 3: "hard"};
    double backWidth = MediaQuery.of(context).size.width;
    double backHeight = MediaQuery.of(context).size.height;

    final YogaActivity pose = ModalRoute.of(context)!.settings.arguments as YogaActivity;
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: ListView(
        children: [
          Center(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WavyConatiner(
                  child: Container(
                    width: double.infinity,
                    color: AppStyles.navBarColor,
                    height: 125,
                    padding: const EdgeInsets.only(left: 20, top: 40),
                    child:Text(pose.name, style:AppStyles.infoMessageStyle()),
                  ),
                ),
                 const SizedBox(height: 25,),

                Stack(
                  children: [
                    Center(
                      child: FittedBox(
                        child: Lottie.asset(
                          'assets/images/background.json', animate: true,height: 270,
                        ),
                      ),
                    ),
                    Center(child: Image.asset(pose.imageUrl , height: 200,)),
                  ],
                ),
                // DefaultButton(text: "Exercise", onPressed: (){
                //   Navigator.pushReplacementNamed(context, AppRoutes.exerciseRoute, arguments: pose);
                // })
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               const Text('Difficulty ',style: TextStyle(fontSize: 19,fontFamily: 'Poppins-Bold',fontWeight: FontWeight.w800),),
               const SizedBox(height: 10,),
               Row(
                   children:  [
                     Padding (
                       padding:  const EdgeInsets.only(left: 12,top: 10, bottom:10,right: 8),
                       child: Icon(FontAwesomeIcons.dumbbell,color: pose.getDifficultyColor(),size: 18,),
                     ),
                     Padding(
                       padding:const EdgeInsets.only(left: 10,top: 10, bottom:10,right: 8),
                       child: Icon(FontAwesomeIcons.dumbbell,color:  pose.getDifficultyColor(),size: 18,),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(left: 10,top: 10, bottom:10,right: 8),
                       child:Icon(FontAwesomeIcons.dumbbell,color:  pose.getDifficultyColor(),size: 18,),
                     ),
                   const SizedBox(width: 100,),
                     Text("${difficultyDisplay[pose.difficulty]}", style: const TextStyle(fontSize: 16,fontFamily: 'Poppins-Regular',color: Colors.black54),),
                   ],
                 ),
                const SizedBox(height: 10,),
                const Text('Description',style: TextStyle(fontSize: 19,fontFamily: 'Poppins-Bold',fontWeight: FontWeight.w800),),
                const SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(pose.description),
                ),
                const SizedBox(height: 10,),
                const Text('Benefits',style: TextStyle(fontSize: 19,fontFamily: 'Poppins-Bold',fontWeight: FontWeight.w800),),
                const SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(pose.benefits),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
