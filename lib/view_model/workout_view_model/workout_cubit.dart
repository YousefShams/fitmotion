// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/enums/exercise_mode.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:fitmotion/view_model/workout_view_model/workout_states.dart';
import '../../model/activity_model.dart';
import '../../shared/services/exercise_variables.dart';


class WorkoutCubit extends Cubit<WorkoutState> {
  WorkoutCubit() : super(WorkoutLoadingState());

  static WorkoutCubit get(context) => BlocProvider.of(context);


  //STATES
  late List<Activity> yogaData;
  late List<Activity> fitnessData;

  late List<Activity> yogaDataView;
  late List<Activity> fitnessDataView;

  final yogaSearchController = TextEditingController();
  final fitnessSearchController = TextEditingController();


  final Map difficultyDisplay = {1: "Easy", 2: "Medium", 3: "Hard"};

  bool isFitnessPoseFound = true;
  bool isYogaPoseFound = true;

  //EVENTS
  Future getExercises() async {
    final result = await compute(Utils.loadExercises, null);
    yogaData = result[0];
    fitnessData = result[1];
    yogaDataView = yogaData.toList();
    fitnessDataView = fitnessData.toList();
    emit(WorkoutSuccessState());
  }


  Map searchEvent(List<Activity> activityData, ActivityType type) {
    final searchText = type == ActivityType.yoga ? yogaSearchController.text : fitnessSearchController.text;
    List<Activity> searchedPoses = activityData.where((pose) => pose.name.toLowerCase().contains(searchText.toLowerCase())).toList();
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
    Map result = searchEvent(yogaData, ActivityType.yoga);
    yogaDataView = result["activities"] as List<Activity>;
    isYogaPoseFound = result["isFound"] as bool;

    emit(WorkoutSearchState());
  }

  void fitnessSearchEvent(String searchText) {
    Map result = searchEvent(fitnessData, ActivityType.fitness);
    fitnessDataView = result["activities"] as List<Activity>;
    isFitnessPoseFound = result["isFound"] as bool;

    emit(WorkoutSearchState());
  }

  void onPosePressed(context, Activity pose, {bool replacementNavigator = false}) {
    ExerciseVariables.setExerciseMode(ExerciseMode.practice);
    ExerciseVariables.setExercises([pose]);
    final argument = {"pose" : pose, "visible" : true};
    if(replacementNavigator) {
      Navigator.pushReplacementNamed(context, AppRoutes.poseDetailsRoute, arguments: argument);
    } else {
      Navigator.pushNamed(context, AppRoutes.poseDetailsRoute, arguments: argument);
    }
  }

  void resetView(int index) {
    if(index == 0) yogaDataView = yogaData.toList();
    else fitnessDataView = fitnessData.toList();
    emit(WorkoutSuccessState());
  }


}

