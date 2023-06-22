import 'package:flutter/material.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/view/workout_view/workout.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import 'package:showcaseview/showcaseview.dart';
import 'components/home_components.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final journeyKey = GlobalKey();
  final yogaKey = GlobalKey();
  final fitnessKey = GlobalKey();
  final localApi = LocalApi();



  @override
  void initState() {
    super.initState();

    localApi.getData(databaseName: DBKeys.authBoxKey, id: DBKeys.isFirstShowcase).then((isFirst) {
      if(isFirst != true) {
        WidgetsBinding.instance.addPostFrameCallback((_) =>
            ShowCaseWidget.of(context).startShowCase(
                [journeyKey, yogaKey, fitnessKey])
        );
        localApi.saveData(databaseName: DBKeys.authBoxKey, value: {DBKeys.isFirstShowcase:true});
      }
    });
  }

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
                HomeTitle("${cubit.user?.name}", context),
                HomeContinue(height: screenHeight, prevPosesLen: cubit.user!.previousPosesNames.length, globalKey: journeyKey,),
                HomeYoga(screenHeight, () { Navigator.push(context, PageTransition(const WorkoutScreen(0)));}, globalKey: yogaKey,),
                HomeFitness(screenHeight, () {  Navigator.push(context, PageTransition(const WorkoutScreen(1))); }, globalKey: fitnessKey,)
              ],
            ),
        ),
      ),
    );

  }
}
