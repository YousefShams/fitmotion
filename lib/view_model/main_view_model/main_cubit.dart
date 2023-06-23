// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/view/home_view/home.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import 'package:showcaseview/showcaseview.dart';
import '../../data/local/local_api.dart';
import '../../model/user_model.dart';
import '../../repository/recommendation_repository.dart';
import '../../shared/constants/database_keys.dart';
import '../../shared/routes/app_routes.dart';


class MainCubit extends Cubit<MainState> {
  final RecommendationRepository recommendationRepo;
  final UserRepository userRepo;
  final LocalApi localApi;
  MainCubit(this.recommendationRepo, this.userRepo, this.localApi) : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  UserModel? user;
  int navBarIndex = 2;
  List<UserModel> allCoaches = [];
  dynamic body = const HomeScreen();
  final navBarKey = GlobalKey();

  final journeyKey = GlobalKey();
  final yogaKey = GlobalKey();
  final fitnessKey = GlobalKey();

  final navBarKeys = [GlobalKey(debugLabel: "1"),GlobalKey(debugLabel: "2"),GlobalKey(debugLabel: "3"),GlobalKey(debugLabel: "4"),GlobalKey(debugLabel: "5")];



  // EVENTS
  void ToggleNavBar(index, context) {
    navBarIndex = index;
    body = AppRoutes.navBarScreens().values.toList()[navBarIndex];
    emit(PageChangeState());
  }


  Future startShowcase(context) async {
    final isFirst = await localApi.getData(databaseName: DBKeys.authBoxKey, id: DBKeys.isFirstShowcase);

    if(isFirst != true) {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          ShowCaseWidget.of(context).startShowCase([journeyKey, yogaKey, fitnessKey, ...navBarKeys])
      );
      localApi.saveData(databaseName: DBKeys.authBoxKey, value: {DBKeys.isFirstShowcase:true});
    }
  }


  void playWelcomeSound() {
    final audio = AudioService();
    Future.delayed(const Duration(seconds: 1), () {
      audio.playWelcomeSound();
    });
  }


  void GetUserLocalData() async {
    emit(DatabaseLoadingState());

    user = await userRepo.getCurrentUserFromLocal();

    final recommendedPosesNames = await recommendationRepo.getRecommendedExercises(user!.level, userRepo);
    await userRepo.saveRecommendedPosesInLocal(recommendedPosesNames);

    emit(DatabaseSuccessState());
  }


  void SetCoaches(List<UserModel> coaches) {
    allCoaches = coaches.toList();
  }

}