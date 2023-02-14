import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/constants/poses_data.dart';
import 'package:onboarding/view_model/workout_view_model/workout_states.dart';
import '../../shared/services/exercise_variables.dart';


final List<Activity> yogaData = YogaPoses.map((pose) => Activity.fromDatabase(pose)).toList();

class WorkoutCubit extends Cubit<WorkoutState> {
  WorkoutCubit() : super(WorkoutInitialState());

  static WorkoutCubit get(context) => BlocProvider.of(context);

  //STATES
  List<Activity> yogaDataView = yogaData.toList();
  final List<Activity> fitnessData = [];

  final Map difficultyDisplay = {1 : "easy", 2:"med", 3: "hard"};

  bool isFitnessPoseFound = true;
  bool isYogaPoseFound = true;

  //EVENTS
  void yogaSearchEvent(String searchText) {

    List<Activity> searchedPoses = yogaData.where((pose) => pose.name.toLowerCase().contains(searchText)).toList();
    isYogaPoseFound = true;

    if (searchText.isNotEmpty && searchedPoses.isNotEmpty) {
      yogaDataView = searchedPoses.toList();
    }

    else if (searchText.isNotEmpty && searchedPoses.isEmpty) {
      isYogaPoseFound = false;
    }

    else {
      yogaDataView = yogaData.toList();
    }

    emit(YogaSearchState());
  }

  void fitnessSearchEvent(String searchText) {
  }

  void onPosePressed(context, pose) {
    ExerciseVariables.setIsInRecommendedPoses(false);
    ExerciseVariables.setPoses([pose]);
    Navigator.pushNamed(context, AppRoutes.poseDetailsRoute, arguments: pose);
  }
}