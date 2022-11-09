// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/Onboard/View/onboard.dart';
import 'package:onboarding/login/view/login.dart';
import '../../coaches/view/coaches.dart';
import '../../home/view/home.dart';
import '../../leaderboards/view/leaderboards.dart';
import '../../main/view/main_app.dart';
import '../../profile/view/profile.dart';
import '../../signup/view/signup.dart';
import '../../workout/view/workout.dart';
import '../styles/AppStyles.dart';
import 'string_consts.dart';

class AppConsts {

  static const imagesPath = "assets/images/";


  //routes
  static dynamic routes(context) => {
    "/onboard" : (context) => const OnboardScreen(),
    "/login" : (context) =>   LoginScreen(),
    "/signup" : (context) =>  const SignupScreen(),
    "/main" : (context) =>  const MainScreen(),
    "/home" : (context) =>  const HomeScreen(),
    "/workout" : (context) =>  const WorkoutScreen(),
    "/profile" : (context) =>  const ProfileScreen(),
    "/coaches" : (context) =>  const CoachesScreen(),
    "/leaderboards" : (context) =>  const LeaderboardsScreen(),
  };

  static Future<String> initialRoute() async {

    //Opening database and getting some data from it
    Box database = await Hive.openBox("user");
    bool? isOnBoard = database.get('isOnBoard');
    bool? isSignedUp = database.get('isSignedUp');
    bool? isSignedIn = database.get('isSignedIn');

    if (isOnBoard==null) {
      return "/onboard";
    }

    else if (isSignedIn == true) {
      return "/main";
    }

    else {
      return "/login";
    }

  }

  static var navBarRoutes = ["/leaderboards", "/coaches", "/home", "/workout", "/profile"];

  static List<Widget> screens = const [LeaderboardsScreen(), CoachesScreen(), HomeScreen(), WorkoutScreen(), ProfileScreen()];

  //Onboard
  static const onBoardImages = ["onboard1.json", "onboard5.json","onboard4.json"];

  static final onBoard = List.generate(3,
    (index) =>
    {
      "image": imagesPath + onBoardImages[index],
      "title": StringConsts.onBoardTitles[index],
      "caption": StringConsts.onBoardCaptions[index]
    }
  );


  //Signup
  static const Map signupImageUrls = {
    "female" : {
      "small" :"${imagesPath}female-small.jpg",
      "large" :"${imagesPath}female-large.jpg"
    },
    "male" : {
      "small" :"${imagesPath}male-small.jpg",
      "large" :"${imagesPath}male-large.jpg"
    },
  };

  static const signupImage = "${imagesPath}signup.png";

}
