import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/yoga_activity_model.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/view_model/workout_view_model/workout_states.dart';
import '../../data/exercises/fitness_data.dart';
import '../../data/exercises/poses_data.dart';
import '../../model/activity_model.dart';
import '../../model/fitness_activity_model.dart';
import '../../shared/services/exercise_variables.dart';


class WorkoutCubit extends Cubit<WorkoutState> {
  WorkoutCubit() : super(WorkoutLoadingState());

  static WorkoutCubit get(context) => BlocProvider.of(context);


  //STATES
  late List<Activity> yogaData;
  late List<Activity> fitnessData;

  late List<Activity> yogaDataView;
  late List<Activity> fitnessDataView;

  final Map difficultyDisplay = {1 : "easy", 2:"med", 3: "hard"};

  bool isFitnessPoseFound = true;
  bool isYogaPoseFound = true;

  //EVENTS
  Future getExercises() async {
    final result = await compute(_loadExercises, null);
    yogaData = result[0];
    fitnessData = result[1];
    yogaDataView = yogaData.toList();
    fitnessDataView = fitnessData.toList();
    emit(WorkoutSuccessState());
  }

  List _loadExercises(_) {
    List exercises = [];
    exercises.add(YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList());
    exercises.add(FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList());
    return exercises;
  }

  Map searchEvent(String searchText, List<Activity> activityData) {

    List<Activity> searchedPoses = activityData.where((pose) => pose.name.toLowerCase().contains(searchText)).toList();
    Map result = {"isFound" : true, "activities" : <Activity>[]};

    if (searchText.isNotEmpty && searchedPoses.isNotEmpty) {
      result["activities"] = searchedPoses.toList();
    }

    else if (searchText.isNotEmpty && searchedPoses.isEmpty) {
      result["isFound"] = false;
    }

    else {
      result["activities"] = activityData.toList();
    }
    return result;
  }

  void yogaSearchEvent(String searchText) {
    Map result = searchEvent(searchText, yogaData);
    yogaDataView = result["activities"] as List<Activity>;
    isYogaPoseFound = result["isFound"] as bool;

    emit(WorkoutSearchState());
  }

  void fitnessSearchEvent(String searchText) {
    Map result = searchEvent(searchText, fitnessData);
    fitnessDataView = result["activities"] as List<Activity>;
    isFitnessPoseFound = result["isFound"] as bool;

    emit(WorkoutSearchState());
  }

  void onPosePressed(context, pose) {
    ExerciseVariables.setIsInRecommendedExercises(false);
    ExerciseVariables.setExercises([pose]);
    Navigator.pushNamed(context, AppRoutes.poseDetailsRoute, arguments: pose);
  }


}

