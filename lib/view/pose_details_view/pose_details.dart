import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/components/default_button.dart';
import 'package:fitmotion/shared/components/instructions_guide.dart';
import 'package:fitmotion/shared/components/page_title.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:fitmotion/view/pose_details_view/components/tutorial_page.dart';
import '../../../shared/components/wave_shape.dart';
import '../../model/activity_model.dart';
import '../../shared/routes/app_routes.dart';


class PoseDetailsScreen extends StatelessWidget {
  const PoseDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Map difficultyDisplay = {1 : "easy", 2:"medium", 3: "hard"};
    final Map data = ModalRoute.of(context)!.settings.arguments as Map;
    final pose = data["pose"] as Activity;
    final visible = data["visible"];

    return Scaffold(
      appBar: FitmotionAppBarWithBack(context),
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
                    padding: const EdgeInsets.only(left: 20, top: 20),
                    child:PageTitle(pose.name),
                  ),
                ),
                 const SizedBox(height: 25),
                Stack(
                  children: [
                    Center(
                      child: Lottie.asset(
                        AssetsData.bubbleAnimation,
                        animate: true ,height: 250,
                        frameRate: FrameRate(45)
                      ),
                    ),
                    Center(child:
                        (!pose.imageUrl.contains("json")) ?
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: (pose.imageUrl.contains('svg')) 
                                ? SvgPicture.asset(pose.imageUrl, height: 250) 
                                : Image.asset(pose.imageUrl , height: 250)
                        ) :
                        Lottie.asset(pose.imageUrl , height: 250, frameRate: FrameRate(60))
                    ),
                    Visibility(
                      visible: pose.tutorialId != null,
                      child: Container(
                        alignment: Alignment.topLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: FloatingActionButton(
                          mini: true,
                            elevation: 0,
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder:
                                  (context) => TutorialPage(exerciseName: pose.name,
                                    tutorialId: pose.tutorialId!, description: pose.description,)
                              ));
                            },
                            child: const Icon(Icons.ondemand_video_rounded, color: Colors.white,)),
                      ),
                    ),
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 13.0),
                          child: FloatingActionButton(
                            mini: true,
                              elevation: 0,
                              onPressed: (){
                                showModalBottomSheet(context: context, builder: (context)=>const InstructionsGuide(), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))));
                              },
                              child: const Icon(Icons.rule_rounded, color: Colors.white,)
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               const Text('Difficulty ',style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),),
               const SizedBox(height: 10,),
               Row(
                   children:  [
                     Padding(
                       padding: const EdgeInsets.only(left: 10,top: 10, bottom:10,right: 8),
                       child:Icon(FontAwesomeIcons.dumbbell, size: 18,
                           color: (pose.difficulty>=1) ? pose.getDifficultyColor() : Colors.blueGrey[200]
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(left: 10,top: 10, bottom:10,right: 8),
                       child:Icon(FontAwesomeIcons.dumbbell, size: 18,
                           color: (pose.difficulty>=2) ? pose.getDifficultyColor() : Colors.blueGrey[200]
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(left: 10,top: 10, bottom:10,right: 8),
                       child:Icon(FontAwesomeIcons.dumbbell, size: 18,
                         color: (pose.difficulty>=3) ? pose.getDifficultyColor() : Colors.blueGrey[200]
                       ),
                     ),
                   const SizedBox(width: 100,),
                     Text("${difficultyDisplay[pose.difficulty]}", style: const TextStyle(fontSize: 14, color: Colors.blueGrey),),
                   ],
                 ),
                const SizedBox(height: 10,),
                const Text('Description',style: TextStyle(fontSize: 19,fontWeight: FontWeight.w800),),
                const SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(pose.description),
                ),
                const SizedBox(height: 10,),
                const Text('Benefits',style: TextStyle(fontSize: 19,fontWeight: FontWeight.w800),),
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

        bottomNavigationBar:
        Visibility(
          visible: visible,
            child: Container(
              height: MediaQuery.of(context).size.height*0.1,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: AppStyles.greyBorderColor!, width: 2))),
              child: DefaultButton(text: "Start",expanded: true,size: 20, bellSound: true, onPressed: (){
                Navigator.pushReplacementNamed(context, AppRoutes.exerciseRoute, arguments: pose);
              }),
            )
        ),
    );
  }
}
