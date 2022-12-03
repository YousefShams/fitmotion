// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/fade_page_transition.dart';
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
  static String workoutYogaRoute = "/workout-yoga";
  static String workoutFitnessRoute = "/workout-fitness";
  static String profileRoute = "/profile";
  static String coachesRoute = "/coaches";
  static String leaderboardsRoute = "/leaderboards";

  static final Map<String,Widget> routes = {
    onBoardRoute : const OnboardScreen(),
    loginRoute :     const LoginScreen(),
    signupRoute :   const SignupScreen(),
    mainRoute :     const MainScreen(),
    homeRoute :     const HomeScreen(),
    workoutYogaRoute :  const WorkoutScreen(0),
    workoutFitnessRoute :  const WorkoutScreen(1),
    profileRoute :  const ProfileScreen(),
    coachesRoute :  const CoachesScreen(),
    leaderboardsRoute : const LeaderboardsScreen(),
  };

  //routes
  static Route? onGenerateRoute(RouteSettings currentRoute) {

    for (String routeName in routes.keys) {

      if(currentRoute.name == routeName) {
        return FadeSlideTransition(routes[routeName]!);
      }

    }
    throw UnsupportedError('Unknown route: ${currentRoute.name}');
  }




  static Future<String> initialRoute() async {
    final userRepo = UserRepository();

    final Map user = await userRepo.getDataFromLocal();
    final isOnBoard = user["isOnBoard"];
    final isSignedIn = user["isSignedIn"];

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

  static Map <String,Widget> navBarScreens(index) {
   if(index == 0) {
     return {
       "leaderboards" :  const LeaderboardsScreen(),
       "coaches" :  const CoachesScreen(),
       "home" :  const HomeScreen(),
       "workout" : const WorkoutScreen(0),
       "profile" :  const ProfileScreen(),
     };
   }
   else {
     return {
       "leaderboards" :  const LeaderboardsScreen(),
       "coaches" :  const CoachesScreen(),
       "home" :  const HomeScreen(),
       "workout" : const WorkoutScreen(1),
       "profile" :  const ProfileScreen(),
     };
   }
  }
}
