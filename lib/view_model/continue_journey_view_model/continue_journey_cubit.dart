import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/model/activity_model.dart';
import 'package:fitmotion/model/recommended_poses.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/enums/exercise_mode.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/constants/database_keys.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:fitmotion/view_model/continue_journey_view_model/continue_journey_states.dart';
import '../../repository/calculator_repository.dart';
import '../../shared/services/exercise_variables.dart';

class ContinueJourneyCubit extends Cubit<ContinueJourneyState> {
  final UserRepository userRepo;
  final CalculatorRepository exerciseRepo;
  ContinueJourneyCubit(this.userRepo, this.exerciseRepo) : super(ContinueJourneyInitialState());

  static ContinueJourneyCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  List<Activity> poses = [];


  //EVENTS
  Future getRecommendedPoses({bool ignoreDate = false}) async {
    final recommendedPosesJson = await userRepo.getAllDataFromLocal(DBKeys.recommendedPosesBoxKey);
    final recommendedPoses = RecommendedPoses.fromDatabase(recommendedPosesJson);
    final recommendedDate = DateTime(recommendedPoses.year,recommendedPoses.month,recommendedPoses.day);
    final now = DateTime.now();

    debugPrint("now: $now");
    debugPrint("recommendedDate: $recommendedDate");

    if(now.isAfter(recommendedDate) || ignoreDate) {
      poses = Utils.getPosesFromNames(recommendedPoses.poseNames);
    }

    else {
      poses = [];
    }

    emit(ContinueJourneySuccessState());
  }

  Future showExercises() async {
    await getRecommendedPoses(ignoreDate: true);
    emit(ContinueJourneySuccessState());
  }

  int getSeconds() {
    return exerciseRepo.calculateExerciseEstimatedTime(poses);
  }

  Future onStartPressed(context) async {
    await getRecommendedPoses(ignoreDate: true);

    ExerciseVariables.setExerciseMode(ExerciseMode.journey);
    ExerciseVariables.setExercises(poses);
    
    Navigator.pushReplacementNamed(context, AppRoutes.restRoute, arguments: true);
  }

}