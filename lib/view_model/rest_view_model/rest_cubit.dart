import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../data/local/local_api.dart';
import '../../model/activity_model.dart';
import '../../repository/tts_repository.dart';
import 'rest_states.dart';


class RestCubit extends Cubit<RestState> {
  final LocalApi localApi;
  RestCubit(this.localApi) : super(RestLoadingState());

  static RestCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  int restCounter = ExerciseConsts.restTime;
  Timer? restTimer;
  int restTimeAddFactor = 20;
  late Activity pose;
  late bool isFirstPose;
  bool isSkipped = false;

  //EVENTS
  void init() {
    emit(RestLoadingState());
    pose = ExerciseVariables.getCurrentExercise();
    isFirstPose = ExerciseVariables.isFirstExercise();
    emit(RestSuccessState());
  }

  void speakPoseDetails() {
    final duration = Utils.getExerciseLengthTtsString(pose.calculator.getType(), pose.length);
    final restText = !isFirstPose ? "Take a rest, " : "";
    final exercisePos = isFirstPose ? "first" : "next";
    final exerciseText = "The $exercisePos exercise is: ${pose.name},\n $duration";
    final text = restText + exerciseText;
    TtsRepository.speak(text);
  }


  Future startCounter(context, {int? counter}) async {

    if(counter==null) {
      await getLocalRestTime();
    } else {
      restCounter = counter;
      emit(RestSuccessState());
    }

    restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {

      if (restCounter <= 6 && restCounter > 1) {
        final text = "${restCounter - 1}";
         if(!isSkipped) TtsRepository.speak(text);
      }


      if(restCounter > 1) {
        restCounter--;
      }

      else {
        onTimerFinish(context);
      }

      emit(RestUpdateTimerState());
    });

  }

  Future addRestTime() async {
    for(int i = 0 ; i<restTimeAddFactor ; i++) {
      restCounter += 1;
      await Future.delayed(const Duration(milliseconds: 15), (){});
      emit(RestAddTimeState());
    }
  }

  Future skipRestTime() async {
    isSkipped = true;
    emit(RestSuccessState());
    while(restCounter > 0) {
      restCounter -= 1;
      await Future.delayed(const Duration(milliseconds: 15), (){});
      emit(RestSkipTimeState());
    }
  }

  void onTimerFinish(context) {
    restTimer?.cancel();
    Navigator.pushReplacementNamed(context, AppRoutes.exerciseRoute, arguments: pose);
  }

  void onNavigateToDetails(context) async {
    restTimer?.cancel();
    await Navigator.pushNamed(context, AppRoutes.poseDetailsRoute,arguments: {"pose": pose, "visible" : false});
    startCounter(context, counter: restCounter);
    emit(RestSuccessState());
  }


  Future getLocalRestTime() async {
    emit(RestLoadingState());
    const dbName = DBKeys.settingsBoxKey;
    const restKey = DBKeys.restSecondsKey;
    final result = await localApi.getData(databaseName: dbName, id: restKey);
    restCounter = result == null ? restCounter : (result as int);
    emit(RestSuccessState());
  }


  @override
  Future close() {
    restTimer?.cancel();
    return super.close();
  }
}