import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/model/plan_type.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../../../repository/exercise_repository.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_cubit.dart';
import '../../../view_model/program_exercises_view_model/program_exercises_states.dart';


class ProgramExercisesBloc extends StatelessWidget {
  final Function(ProgramExercisesCubit cubit) builder;
  final PlanType planType;
  const ProgramExercisesBloc({Key? key, required this.builder, required this.planType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgramExercisesCubit(UserRepository(LocalApi(), RemoteApi()),
        CalculatorRepository()
      )..getPoses(planType),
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
