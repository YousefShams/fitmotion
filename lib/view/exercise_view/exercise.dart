import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:onboarding/view/exercise_view/components/exercise_bloc.dart';



class ExerciseScreen extends StatelessWidget {
  const ExerciseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExerciseBloc(
      builder: (cubit) {
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: CameraPreview(cubit.camController)
            ),
            ...cubit.landmarksWidgets
          ],
        );
      },
    );
  }
}
