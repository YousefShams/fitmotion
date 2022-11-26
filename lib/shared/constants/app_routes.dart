// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../../view/coaches_view/coaches.dart';
import '../../view/home_view/home.dart';
import '../../view/leaderboards_view/leaderboards.dart';
import '../../view/login_view/login.dart';
import '../../view/main_view/main_app.dart';
import '../../view/onboard_view/onboard.dart';
import '../../view/profile_view/profile.dart';
import '../../view/signup_view/signup.dart';
import '../../view/workout_view/workout.dart';


class AppRoutes {

  //route names
  static String onBoardRoute = "/onboard";
  static String loginRoute  = "/login";
  static String signupRoute = "/signup";
  static String mainRoute = "/main";
  static String homeRoute = "/home";
  static String workoutRoute = "/workout";
  static String profileRoute = "/profile";
  static String coachesRoute = "/coaches";
  static String leaderboardsRoute = "/leaderboards";

  //routes
  static dynamic routes(context) => {
    onBoardRoute : (context) => const OnboardScreen(),
    loginRoute : (context) =>   const LoginScreen(),
    signupRoute : (context) =>  const SignupScreen(),
    mainRoute : (context) =>  const MainScreen(),
    homeRoute : (context) =>  const HomeScreen(),
    workoutRoute : (context) =>  const WorkoutScreen(),
    profileRoute : (context) =>  const ProfileScreen(),
    coachesRoute : (context) =>  const CoachesScreen(),
    leaderboardsRoute : (context) =>  const LeaderboardsScreen(),
  };

  static Future<String> initialRoute() async {
    final userRepo = UserRepository();

    final Map user = await userRepo.getDataFromLocal();
    final isOnBoard = user!["isOnBoard"];
    final isSignedIn = user!["isSignedIn"];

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

  static var navBarRoutes = [leaderboardsRoute, coachesRoute, homeRoute, workoutRoute, profileRoute];

  static List<Widget> screens = const [LeaderboardsScreen(), CoachesScreen(), HomeScreen(), WorkoutScreen(), ProfileScreen()];
}
