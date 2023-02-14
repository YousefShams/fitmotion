// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/view/home_view/home.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import '../../model/user_model.dart';
import '../../repository/user_calculator_repository.dart';
import '../../shared/constants/app_routes.dart';


class MainCubit extends Cubit<MainState> {
  final UserCalculatorRepository userCalcRepo;
  final UserRepository userRepo;

  MainCubit(this.userCalcRepo, this.userRepo) : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  UserModel? userData;
  int navBarIndex = 2; //Home
  int workoutCurrentTapIndex = 0;
  List<UserModel> allCoaches = [];
  dynamic body = const HomeScreen();
  final navBarKey = GlobalKey<CurvedNavigationBarState>();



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

    userData = await userRepo.getCurrentUserFromLocal();

    final recommendedPoses = userCalcRepo.calculateProgression(userData!, userRepo);
    print(recommendedPoses);
    final recommendedPosesNames = recommendedPoses.map((pose) => pose.name).toList();
    await userRepo.saveRecommendedPosesInLocal(recommendedPosesNames);
    // debugPrint(userData?.name);
    // debugPrint("Recommended Poses : ${recommendedPoses.length}");
    emit(DatabaseSuccessState());
  }


  void SetCoaches(coaches) {
    allCoaches = coaches.toList();
  }

}