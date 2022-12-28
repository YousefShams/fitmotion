import 'package:flutter/material.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';
import '../../view_model/exercise_view_model/exercise_cubit.dart';
import 'components/exercise_camera.dart';



class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({Key? key}) : super(key: key);

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if(state == AppLifecycleState.paused) {
      Navigator.pop(context);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance!.removeObserver(this);
    super.dispose();
  }
}
