// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:onboarding/Onboard/View/Onboard.dart';
import 'package:onboarding/login/view/login.dart';
import '../../home/view/home.dart';
import '../../signup/view/signup.dart';
import '../styles/AppStyles.dart';
import 'string_consts.dart';

class AppConsts {

  //routes
  static dynamic routes(context) => {
    "/onboard" : (context) => const OnboardScreen(),
    "/login" : (context) =>   LoginScreen(),
    "/signup" : (context) =>  const SignupScreen(),
    "/home" : (context) =>  const HomeScreen(),
  };

  static String initialRoute(bool? isOnBoard , String? userId) {
    if (isOnBoard==null && (userId == null || userId == "")) {
      return "/onboard";
    }

    else if (isOnBoard==false && (userId == null || userId == "") ) {
      return "/login";
    }

    else {
      return "/home";
    }
  }




  //Onboard
  static const imagesPath = "assets/images/";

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
