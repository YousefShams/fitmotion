// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:onboarding/Onboard/View/Onboard.dart';
import 'package:onboarding/login/view/login.dart';
import '../../signup/view/signup.dart';
import '../styles/AppStyles.dart';
import 'string_consts.dart';

class AppConsts {

  //routes
  static dynamic routes(context) => {
    "/onboard" : (context) => const OnboardScreen(),
    "/login" : (context) =>   LoginScreen(),
    "/signup" : (context) =>  const SignupScreen(),
  };

  static String initialRoute(bool? isOnBoard) => (isOnBoard==null) ? "/onboard" : "/login";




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
      "small" :"https://react.semantic-ui.com/images/avatar/small/jenny.jpg",
      "large" :"https://react.semantic-ui.com/images/avatar/large/jenny.jpg"
    },
    "male" : {
      "small" :"https://react.semantic-ui.com/images/avatar/small/justen.jpg",
      "large" :"https://react.semantic-ui.com/images/avatar/large/justen.jpg"
    },
  };

  static const signupImage = "${imagesPath}signup.png";

}
