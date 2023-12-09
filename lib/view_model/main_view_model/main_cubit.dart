// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/general_constants.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/view/home_view/home.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import 'package:showcaseview/showcaseview.dart';
import '../../data/local/local_api.dart';
import '../../model/exercise_tracker.dart';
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
  List<ExerciseTracker> weeklyTrackers = [];
  int navBarIndex = 2;

  dynamic body = const HomeScreen();
  final navBarKey = GlobalKey();

  final journeyKey = GlobalKey();
  final trainingKey = GlobalKey();
  final practiceKey = GlobalKey();

  final navBarKeys = [GlobalKey(debugLabel: "1"),GlobalKey(debugLabel: "2"),
    GlobalKey(debugLabel: "3"),GlobalKey(debugLabel: "4"),GlobalKey(debugLabel: "5")];

  int weekGoalNumber = GeneralConstants.defaultWeekGoalNumber;

  // EVENTS
  void toggleNavBar(index, context) {
    navBarIndex = index;
    body = AppRoutes.navBarScreens[navBarIndex];
    emit(PageChangeState());
  }


  Future startShowcase(context) async {
    final isFirst = await localApi.getData(databaseName: DBKeys.authBoxKey,
        id: DBKeys.isFirstShowcase);

    if(isFirst != true) {
      WidgetsBinding.instance.addPostFrameCallback((_) =>
          ShowCaseWidget.of(context).startShowCase([journeyKey, trainingKey, practiceKey, ...navBarKeys])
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


  void getUserLocalData() async {
    emit(DatabaseLoadingState());

    user = userRepo.getCurrentUserFromLocal();

    final recommendedPosesNames = await recommendationRepo.getRecommendedExercises
      (user!, userRepo);

    await userRepo.saveRecommendedPosesInLocal(recommendedPosesNames);

    final trackers = await userRepo.getExerciseTrackerFromLocal();
    weeklyTrackers = filterThisWeekTrackers(trackers).toList();
    weekGoalNumber = userRepo.getWeekGoalNumber();

    emit(DatabaseSuccessState());
  }

  DateTime get weekStartDate {
    final now = DateTime.now();
    final weekDayIndex = (now.weekday+7-GeneralConstants.weekStartDay)%7;
    return DateTime(now.year,now.month, now.day-weekDayIndex);
  }

  List<ExerciseTracker> filterThisWeekTrackers(List<ExerciseTracker> trackers) {
    final weeklyTrackers = trackers.where((tracker)=> !tracker.date.isBefore(
        weekStartDate)).toList();
    weeklyTrackers.sort((a,b)=> a.date.millisecondsSinceEpoch.compareTo(b.date.millisecondsSinceEpoch));
    return weeklyTrackers.toList();
  }

}