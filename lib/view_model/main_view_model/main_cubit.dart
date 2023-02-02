// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/view/home_view/home.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import '../../data/local_api.dart';
import '../../data/remote_api.dart';
import '../../model/activity_model.dart';
import '../../model/user_model.dart';
import '../../repository/user_calculator_repository.dart';
import '../../shared/constants/app_routes.dart';


class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  UserModel? userData;
  List<Activity> recommendedPoses = [];
  int navBarIndex = 2; //Home
  int workoutCurrentTapIndex = 0;
  List<UserModel> allCoaches = [];
  dynamic body = const HomeScreen();
  final navBarKey = GlobalKey<CurvedNavigationBarState>();
  final userRepo = UserRepository(LocalApi(), RemoteApi());



  // EVENTS
  void ToggleNavBar(index, context) {
    navBarIndex = index;
    body = AppRoutes.navBarScreens(workoutCurrentTapIndex).values.toList()[navBarIndex];
    emit(PageChangeState());
  }

  void ChangeWorkoutTab(index) {
    workoutCurrentTapIndex = index;
    emit(WorkoutChangeState());
  }


  void GetUserLocalData() async {
    emit(DatabaseLoadingState());
    final userCalcRepo = UserCalculatorRepository();
    userData = await userRepo.getCurrentUserFromLocal();
    recommendedPoses = userCalcRepo.calculateProgression(userData!);
    debugPrint(userData?.name);
    debugPrint("${recommendedPoses.length}");
    emit(DatabaseSuccessState());
  }


  void SetCoaches(coaches) {
    allCoaches = coaches.toList();
  }

}

String capitalizeText(String text, {getFirst = false}) {
  final String result;

  List<String> textArray = text.trim().split(" ").map((word) {
    return word.replaceRange(0, 1, word[0].toUpperCase());
  }).toList();

  result = textArray.join(" ");

  return (getFirst) ? textArray[0] : result;
}