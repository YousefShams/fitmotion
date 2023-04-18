import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/view/workout_view/workout.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import 'components/home_compnents.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var cubit = MainCubit.get(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: AnimatedOpacityTransition(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeTitle("${cubit.userData?.name}", context),
                HomeContinue(height: screenHeight, prevPosesLen: cubit.userData!.previousPosesNames.length,),
                HomeYoga(screenHeight, () { Navigator.push(context, PageTransition(const WorkoutScreen(0)));} ),
                HomeFitness(screenHeight, () {  Navigator.push(context, PageTransition(const WorkoutScreen(1))); } )
              ],
            ),
        ),
      ),
    );

  }

}
