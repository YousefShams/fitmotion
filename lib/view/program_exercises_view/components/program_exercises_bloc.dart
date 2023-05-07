import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/ai_repository.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../../../repository/exercise_repository.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_cubit.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_states.dart';


class ProgramExercisesBloc extends StatelessWidget {
  final Function(ProgramExercisesCubit cubit) builder;
  final ActivityCategory exercisesCategory;
  const ProgramExercisesBloc({Key? key, required this.builder, required this.exercisesCategory}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgramExercisesCubit(UserRepository(LocalApi(), RemoteApi()),
        CalculatorRepository(), AiRepository()
      )..getPoses(exercisesCategory),
      child: BlocBuilder<ProgramExercisesCubit,ProgramExercisesState>(
        builder: (context, state) {
         ProgramExercisesCubit cubit = ProgramExercisesCubit.get(context);
         return builder(cubit);
        }
      ),
    );
  }
}
