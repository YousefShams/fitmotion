import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/detector_repository.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/landmarks_widgets_repository.dart';
import 'package:onboarding/repository/mirror_checker_repository.dart';
import 'package:onboarding/repository/status_calculator_repository.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_states.dart';
import '../../../model/activity_model.dart';
import '../../../repository/error_speech_repository.dart';
import '../../../repository/success_speech_repository.dart';
import '../../../shared/components/loading_screen.dart';

//I made a separate widget for the cubit of the screen so the code is more clean
class ExerciseBloc extends StatelessWidget {
  final Function(ExerciseCubit cubit) builder;
  final Activity pose;
  const ExerciseBloc({required this.builder, Key? key, required this.pose}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => ExerciseCubit(CalculatorRepository(), DetectorRepository(),
          LandmarksWidgetsRepository(), StatusCalculatorRepository(),
          ErrorSpeechRepository(), SuccessSpeechRepository(), MirrorCheckerRepository(),
        UserRepository(LocalApi(), RemoteApi())
      )..processCameraFrames(pose, context, height,width),

      child: BlocConsumer<ExerciseCubit, ExerciseState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is ExerciseCameraLoadingState) { return const LoadingScreen();}
          else { return builder(ExerciseCubit.get(context)); }
        },
      ),
    );
  }
}
