import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/shared/constants/general_constants.dart';
import 'package:onboarding/view/home_view/components/home_week_goal.dart';
import 'package:onboarding/view/workout_view/workout.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import 'components/home_components.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int weekGoalNumber = GeneralConstants.defaultWeekGoalNumber;

  @override
  void initState() {
    super.initState();
    MainCubit cubit = MainCubit.get(context);
    weekGoalNumber = cubit.weekGoalNumber;
    cubit.startShowcase(context);
  }

  void updateWeekGoal(int? newWeekGoal) {
    if(newWeekGoal!=null) setState(() { weekGoalNumber = newWeekGoal; });
  }

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height - kBottomNavigationBarHeight;
    var cubit = MainCubit.get(context);
    return AnimatedOpacityTransition(
         Scaffold(
          appBar: AppBar(title: HomeTitle("${cubit.user?.name}", context), titleSpacing: 3),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeWeekGoal(
                  weeklyTrackers: cubit.weeklyTrackers,
                  weekStartDate: cubit.weekStartDate,
                  weekGoalNumber: weekGoalNumber,
                  updateWeekGoal: updateWeekGoal
                ),
                HomeContinue(height: screenHeight, prevPosesLen: cubit.user!.previousPosesNames.length, globalKey: cubit.journeyKey,),
                HomeTraining(screenHeight, () { cubit.toggleNavBar(1, context); }, globalKey: cubit.trainingKey,),
                HomePractice(screenHeight, () {  Navigator.push(context, PageTransition(const WorkoutScreen(0))); }, globalKey: cubit.practiceKey,)
              ],
            ),
          ),
      ),
    );

  }
}
