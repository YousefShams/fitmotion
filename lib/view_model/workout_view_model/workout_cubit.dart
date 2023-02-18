import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/fitness_activity_model.dart';
import 'package:onboarding/model/yoga_activity_model.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/fitness_data.dart';
import 'package:onboarding/shared/constants/poses_data.dart';
import 'package:onboarding/view_model/workout_view_model/workout_states.dart';
import '../../model/activity_model.dart';
import '../../shared/services/exercise_variables.dart';


final List<Activity> yogaData = YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList();
final List<Activity> fitnessData = FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList();

class WorkoutCubit extends Cubit<WorkoutState> {
  WorkoutCubit() : super(WorkoutInitialState());

  static WorkoutCubit get(context) => BlocProvider.of(context);


  //STATES
  List<Activity> yogaDataView = yogaData.toList();
  List<Activity> fitnessDataView = fitnessData.toList();

  final Map difficultyDisplay = {1 : "easy", 2:"med", 3: "hard"};

  bool isFitnessPoseFound = true;
  bool isYogaPoseFound = true;

  //EVENTS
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
    ExerciseVariables.setIsInRecommendedPoses(false);
    ExerciseVariables.setPoses([pose]);
    Navigator.pushNamed(context, AppRoutes.poseDetailsRoute, arguments: pose);
  }
}

