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
              child: (cubit.isImage) ?
              Image.memory(cubit.currentFrame,
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,) : SizedBox(),
            ),
            Positioned(
              top: (cubit.landmark.isNotEmpty)? cubit.landmark[1] : -20,
              right: (cubit.landmark.isNotEmpty)? cubit.landmark[0] : -20,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.pink,),
              ),
            )
          ],
        );
      },
    );
  }
}
