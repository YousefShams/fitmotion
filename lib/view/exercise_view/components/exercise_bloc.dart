import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/camera_repository.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_cubit.dart';
import 'package:onboarding/view_model/exercise_view_model/exercise_states.dart';

import '../../../shared/components/loading_screen.dart';

class ExerciseBloc extends StatelessWidget {
  final Function(ExerciseCubit cubit) builder;
  const ExerciseBloc({required this.builder, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExerciseCubit(CameraRepository())..initCamera(),
      child: BlocConsumer<ExerciseCubit, ExerciseState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = ExerciseCubit.get(context);
          if (state is ExerciseCameraLoadingState) { return const LoadingScreen();}
          else { return builder(ExerciseCubit.get(context)); }
        },
      ),
    );
  }
}
