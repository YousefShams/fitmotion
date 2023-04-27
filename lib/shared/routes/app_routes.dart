// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/view/coach_report_view/coach_report.dart';
import 'package:onboarding/view/continue_journey_view/continue_journey.dart';
import 'package:onboarding/view/exercise_view/exercise.dart';
import 'package:onboarding/view/explore_view/explore.dart';
import 'package:onboarding/view/pose_details_view/pose_details.dart';
import 'package:onboarding/view/pose_finish_view/pose_finish.dart';
import 'package:onboarding/view/profile_view/profile_pages/edit_profile/edit_profile_page.dart';
import 'package:onboarding/view/profile_view/profile_page.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/progress_page.dart';
import 'package:onboarding/view/profile_view/profile_pages/settings/settings_page.dart';
import 'package:onboarding/view/program_exercises_view/program_exercises.dart';
import 'package:onboarding/view/rest_view/rest.dart';
import '../../data/local/local_api.dart';
import '../../data/network/remote_api.dart';
import '../../view/coaches_view/coaches.dart';
import '../../view/home_view/home.dart';
import '../../view/leaderboards_view/leaderboards.dart';
import '../../view/login_view/login.dart';
import '../../view/main_view/main_app.dart';
import '../../view/onboard_view/onboard.dart';
import '../../view/profile_view/profile_pages/settings/components/setting_tts_page.dart';
import '../../view/signup_view/signup.dart';
import '../../view/workout_view/workout.dart';
import '../constants/database_keys.dart';


class AppRoutes {

  //route names
  static String onBoardRoute = "/onboard";
  static String loginRoute  = "/login";
  static String signupRoute = "/signup";
  static String mainRoute = "/main";
  static String homeRoute = "/home";
  static String workoutYogaRoute = "/workout-yoga";
  static String workoutFitnessRoute = "/workout-fitness";
  static String exerciseRoute = "/exercise";
  static String profileRoute = "/profile";
  static String coachesRoute = "/coaches";
  static String leaderboardsRoute = "/leaderboards";
  static String poseDetailsRoute = "/pose-details";
  static String editProfileRoute = '/EditProfilePage';
  static String progressRoute= '/progressPage';
  static String settingsRoute= '/settings';
  static String continueJourneyRoute = '/continueJourney';
  static String restRoute = '/rest';
  static String poseFinishRoute = '/poseFinish';
  static String coachReportRoute = '/coachReport';
  static String programExercisesRoute = '/programExercises';
  static String settingTtsRoute = '/settingTts';








  static final Map<String,Widget> screens = {
    onBoardRoute : const OnboardScreen(),
    loginRoute :     const LoginScreen(),
    signupRoute :   const SignupScreen(),
    mainRoute :     const MainScreen(),
    homeRoute :     const HomeScreen(),
    workoutYogaRoute :  const WorkoutScreen(0),
    workoutFitnessRoute :  const WorkoutScreen(1),
    exerciseRoute : const ExerciseScreen(),
    profileRoute :  const ProfilePage(),
    coachesRoute :  const CoachesScreen(),
    leaderboardsRoute : const LeaderboardsScreen(),
    poseDetailsRoute: const PoseDetailsScreen(),
    editProfileRoute: const EditProfilePage(),
    progressRoute: const ProgressPage(),
    settingsRoute: const SettingsPage(),
    continueJourneyRoute: const ContinueJourneyScreen(),
    restRoute: const RestScreen(),
    poseFinishRoute: const PoseFinishScreen(),
    coachReportRoute: const CoachReportScreen(),
    programExercisesRoute: const ProgramExercisesScreen(),
    settingTtsRoute: const SettingTtsScreen()
  };

  //routes
  static Route? onGenerateRoute(RouteSettings currentRoute) {

    // for (String routeName in routes.keys) {
    //
    //   if(currentRoute.name == routeName) {
    //     if(currentRoute.name == poseDetailsRoute) {
    //       return SlidePageTransition(screens[currentRoute.name]!, setting: currentRoute);
    //     }
        return PageTransition(screens[currentRoute.name]!, setting: currentRoute);
    //   }
    //
    // }
    // throw UnsupportedError('Unknown route: ${currentRoute.name}');
  }


  static Future<String> initialRoute() async {
    final userRepo = UserRepository(LocalApi(), RemoteApi());

    final Map authData = await userRepo.getAllDataFromLocal(DatabaseKeys.authBoxKey);
    final isOnBoard = authData[DatabaseKeys.isOnBoardUserKey];
    final isSignedIn = authData[DatabaseKeys.isSignedInUserKey];

    if (isOnBoard==null) {
      return onBoardRoute;
    }

    else if (isSignedIn == true) {
      return mainRoute;
    }

    else {
      return loginRoute;
    }

  }

  static Map <String,Widget> navBarScreens() {
     return {
       "leaderboards" :  const LeaderboardsScreen(),
       "coaches" :  const CoachesScreen(),
       "home" :  const HomeScreen(),
       "programExercises" : const ExploreScreen(),
       "profile" :  const ProfilePage(),
     };

  }
}
