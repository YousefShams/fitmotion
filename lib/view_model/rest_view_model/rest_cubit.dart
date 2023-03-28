import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/services/exercise_variables.dart';
import '../../model/activity_model.dart';
import 'rest_states.dart';


class RestCubit extends Cubit<RestState> {

  RestCubit() : super(RestInitialState());

  static RestCubit get(context) => BlocProvider.of(context);

  //VARIABLES
  int restCounter = 20;
  Timer? restTimer;
  int restTimeAddFactor = 20;
  Activity pose = ExerciseVariables.getCurrentExercise();
  bool isFirstPose = ExerciseVariables.isFirstRecommendedExercise();

  //EVENTS
  void startCounter(context) {

    restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {

      if(restCounter > 0) {
        restCounter--;
      } else {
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


  @override
  Future close() {
    restTimer?.cancel();
    return super.close();
  }
}