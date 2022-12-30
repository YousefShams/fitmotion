import 'package:flutter/material.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';
import 'components/exercise_camera.dart';



class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({Key? key}) : super(key: key);

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

//here the exercise screen implements or extends abstract class that has a method we will override
class _ExerciseScreenState extends State<ExerciseScreen> with WidgetsBindingObserver {

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return ExerciseBloc(
      builder: (cubit) {
        return Stack(
          children: [
            ExerciseCameraView(cubit.camController, height, width),
            ...cubit.landmarksLineWidgets,
            ...cubit.landmarksCircleWidgets,
          ],
        );
      },
    );
  }


  //this is the overridden method that makes us do actions when the app state changes
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    //when the user minimizes the app, the state becomes paused
    //so we check here if the state of the app is paused, then navigate back when we open the app again
    if(state == AppLifecycleState.paused) {
      Navigator.pop(context);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
