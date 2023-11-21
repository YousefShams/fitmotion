import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/enums/exercise_mode.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/view_model/program_exercises_view_model/program_exercises_states.dart';
import '../../repository/calculator_repository.dart';
import '../../shared/services/exercise_variables.dart';


class ProgramExercisesCubit extends Cubit<ProgramExercisesState> {
  final UserRepository userRepo;
  final CalculatorRepository exerciseRepo;
  ProgramExercisesCubit(this.userRepo, this.exerciseRepo) : super(ProgramExercisesLoadingState());

  static ProgramExercisesCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  late DailyPlan plan;


  //EVENTS
  void getPoses(DailyPlan dailyPlan) async {
    emit(ProgramExercisesLoadingState());

    plan = dailyPlan;

    emit(ProgramExercisesSuccessState());
  }


  int getSeconds() {
    return exerciseRepo.calculateExerciseEstimatedTime(plan.exercises);
  }

  Future onStartPressed(context) async {
    getPoses(plan);
    ExerciseVariables.setExerciseMode(ExerciseMode.dailyPlan);
    ExerciseVariables.setExercises(plan.exercises);
    Navigator.pushNamed(context, AppRoutes.restRoute);
  }

}