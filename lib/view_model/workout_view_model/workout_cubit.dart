import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/pose_model.dart';
import 'package:onboarding/shared/components/fade_page_transition.dart';
import 'package:onboarding/shared/constants/poses_data.dart';
import 'package:onboarding/view/pose_details_view/pose_details.dart';
import 'package:onboarding/view_model/workout_view_model/workout_states.dart';

final List<Pose> yogaData = YogaPoses.map((pose) => Pose(pose["name"], pose["difficulty"], pose["description"], pose["benefits"], pose["imageUrl"])).toList();

class WorkoutCubit extends Cubit<WorkoutState> {
  WorkoutCubit() : super(WorkoutInitialState());

  static WorkoutCubit get(context) => BlocProvider.of(context);

  //STATES
  List<Pose> yogaDataView = yogaData.toList();
  final List<Pose> fitnessData = [];

  final Map difficultyDisplay = {1 : "easy", 2:"med", 3: "hard"};

  bool isFitnessPoseFound = true;
  bool isYogaPoseFound = true;

  //EVENTS
  void yogaSearchEvent(String searchText) {

    List<Pose> searchedPoses = yogaData.where((pose) => pose.name.toLowerCase().contains(searchText)).toList();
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
    Navigator.push(context, SlidePageTransition(PoseDetailsScreen(pose)));
  }
}