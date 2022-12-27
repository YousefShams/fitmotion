import 'package:flutter/material.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';
import 'components/exercise_camera.dart';



class ExerciseScreen extends StatelessWidget {
  const ExerciseScreen({Key? key}) : super(key: key);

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
}
