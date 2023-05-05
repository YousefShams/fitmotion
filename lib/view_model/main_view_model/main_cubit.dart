// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/view/home_view/home.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import '../../model/user_model.dart';
import '../../repository/recommendation_repository.dart';
import '../../shared/routes/app_routes.dart';


class MainCubit extends Cubit<MainState> {
  final RecommendationRepository recommendationRepo;
  final UserRepository userRepo;

  MainCubit(this.recommendationRepo, this.userRepo) : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  UserModel? userData;
  int navBarIndex = 2;
  List<UserModel> allCoaches = [];
  dynamic body = const HomeScreen();
  final navBarKey = GlobalKey<CurvedNavigationBarState>();



  // EVENTS
  void ToggleNavBar(index, context) {
    navBarIndex = index;
    body = AppRoutes.navBarScreens().values.toList()[navBarIndex];
    emit(PageChangeState());
  }


  void playWelcomeSound() {
    final audio = AudioService();
    Future.delayed(const Duration(seconds: 1), () {
      audio.playWelcomeSound();
    });
  }


  void GetUserLocalData() async {
    emit(DatabaseLoadingState());

    userData = await userRepo.getCurrentUserFromLocal();

    final recommendedPoses = await recommendationRepo.calculateProgression(userData!, userRepo);
    final recommendedPosesNames =  recommendedPoses.map((pose) => pose.name).toList();
    await userRepo.saveRecommendedPosesInLocal(recommendedPosesNames);

    emit(DatabaseSuccessState());
  }


  void SetCoaches(List<UserModel> coaches) {
    allCoaches = coaches.toList();
  }

}