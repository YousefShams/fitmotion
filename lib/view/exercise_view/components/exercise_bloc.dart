import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/detector_repository.dart';
import 'package:onboarding/repository/exercise_repository.dart';
import 'package:onboarding/repository/landmarks_widgets_repository.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_states.dart';
import '../../../shared/components/loading_screen.dart';

//I made a separate widget for the cubit of the screen so the code is more clean
class ExerciseBloc extends StatelessWidget {
  final Function(ExerciseCubit cubit) builder;
  const ExerciseBloc({required this.builder, Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => ExerciseCubit(ExerciseRepository(), DetectorRepository(), LandmarksWidgetsRepository())..processCameraFrames(height,width),
      child: BlocBuilder<ExerciseCubit, ExerciseState>(
        builder: (context, state) {
          if (state is ExerciseCameraLoadingState) { return const LoadingScreen();}
          else { return builder(ExerciseCubit.get(context)); }
        },
      ),
    );
  }
}
