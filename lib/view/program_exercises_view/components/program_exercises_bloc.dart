import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../../../repository/calculator_repository.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_cubit.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_states.dart';


class ProgramExercisesBloc extends StatelessWidget {
  final Function(ProgramExercisesCubit cubit) builder;
  final DailyPlan dailyPlan;
  const ProgramExercisesBloc({Key? key, required this.builder, required this.dailyPlan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgramExercisesCubit(UserRepository(LocalApi(), RemoteApi()),
        CalculatorRepository()
      )..getPoses(dailyPlan),
      child: BlocBuilder<ProgramExercisesCubit,ProgramExercisesState>(
        builder: (context, state) {
         ProgramExercisesCubit cubit = ProgramExercisesCubit.get(context);
         return (state is ProgramExercisesLoadingState)
             ? const SizedBox.shrink()
             : builder(cubit);
        }
      ),
    );
  }
}
