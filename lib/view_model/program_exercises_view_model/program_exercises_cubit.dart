import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/enums/exercise_mode.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:onboarding/view_model/program_exercises_view_model/program_exercises_states.dart';
import '../../repository/ai_repository.dart';
import '../../repository/exercise_repository.dart';
import '../../shared/services/exercise_variables.dart';


class ProgramExercisesCubit extends Cubit<ProgramExercisesState> {
  final UserRepository userRepo;
  final CalculatorRepository exerciseRepo;
  final AiRepository aiRepository;
  ProgramExercisesCubit(this.userRepo, this.exerciseRepo, this.aiRepository) : super(ProgramExercisesInitialState());

  static ProgramExercisesCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  List<Activity> poses = [];
  late ActivityCategory category;


  //EVENTS
  void getPoses(ActivityCategory exercisesCategory) async {
    category = exercisesCategory;

    final yogaAndFitnessLists = Utils.loadExercises(null);
    final allExercises = [...yogaAndFitnessLists[0], ...yogaAndFitnessLists[1]];
    List<Activity> exercises = [];


    if(category != ActivityCategory.recommended) {
      for (var exercise in allExercises) {
        if(exercise.categories.contains(exercisesCategory)) {
          exercises.add(exercise);
        }
      }
    }

    else {
      final user = await userRepo.getCurrentUserFromLocal();
      final recommendedExercises = aiRepository.getRecommendedExercises(user!.previousPosesNames);
      exercises = recommendedExercises.toList();
    }

    poses = exercises;

    emit(ProgramExercisesSuccessState());
  }


  int getSeconds() {
    return exerciseRepo.calculateExerciseEstimatedTime(poses);
  }

  Future onStartPressed(context) async {
    getPoses(category);
    ExerciseVariables.setExerciseMode(ExerciseMode.dailyPlan);
    ExerciseVariables.setExercises(poses);
    Navigator.pushNamed(context, AppRoutes.restRoute, arguments: true);
  }

}