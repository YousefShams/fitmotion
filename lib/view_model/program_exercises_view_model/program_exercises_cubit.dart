import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/plans/plans_data.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/model/plan_type.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/enums/exercise_mode.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/view_model/program_exercises_view_model/program_exercises_states.dart';
import '../../repository/exercise_repository.dart';
import '../../shared/services/exercise_variables.dart';


class ProgramExercisesCubit extends Cubit<ProgramExercisesState> {
  final UserRepository userRepo;
  final CalculatorRepository exerciseRepo;
  ProgramExercisesCubit(this.userRepo, this.exerciseRepo) : super(ProgramExercisesLoadingState());

  static ProgramExercisesCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  List<Activity> poses = [];
  late PlanType planType;
  late ActivityCategory category;


  //EVENTS
  void getPoses(PlanType type) async {
    emit(ProgramExercisesLoadingState());
    planType = type;

    final plan = DailyPlan.fromJson(dailyPlans[planType.planId]!);
    // print('[');
    // exercises.forEach((ex) => print("{'name' : '${ex.name}', 'length' : '${ex.length}'},"));
    // print(']');

    poses = plan.exercises.toList();
    category = plan.category;
    emit(ProgramExercisesSuccessState());
  }


  int getSeconds() {
    return exerciseRepo.calculateExerciseEstimatedTime(poses);
  }

  Future onStartPressed(context) async {
    getPoses(planType);
    ExerciseVariables.setExerciseMode(ExerciseMode.dailyPlan);
    ExerciseVariables.setExercises(poses);
    Navigator.pushNamed(context, AppRoutes.restRoute, arguments: true);
  }

}