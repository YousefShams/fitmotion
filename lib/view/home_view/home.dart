import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/view/workout_view/workout.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import 'components/home_components.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    super.initState();
    MainCubit cubit = MainCubit.get(context);
    cubit.startShowcase(context);
  }


  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height - kBottomNavigationBarHeight;
    var cubit = MainCubit.get(context);
    return SingleChildScrollView(
      child: AnimatedOpacityTransition(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeTitle("${cubit.user?.name}", context),
              HomeContinue(height: screenHeight, prevPosesLen: cubit.user!.previousPosesNames.length, globalKey: cubit.journeyKey,),
              HomeYoga(screenHeight, () { Navigator.push(context, PageTransition(const WorkoutScreen(0)));}, globalKey: cubit.yogaKey,),
              HomeFitness(screenHeight, () {  Navigator.push(context, PageTransition(const WorkoutScreen(1))); }, globalKey: cubit.fitnessKey,)
            ],
          ),
      ),
    );

  }
}
