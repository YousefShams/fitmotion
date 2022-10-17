// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names

import 'dart:io';
import 'package:onboarding/Onboard/View/Onboard.dart';
import 'package:onboarding/login/view/login.dart';
import 'package:onboarding/onboard/model/onboard_model.dart';
import '../../signup/view/components/signup.dart';
import 'string_consts.dart';

class AppConsts {
  //Onboard
  static final onBoard = List.generate( 
    3,
    (i) => OnboardModel(
    image: File(imagesPath+images[i]),
    title: titles[i],
    caption: captions[i])
  );
  
  static dynamic routes(context) => {
        "/onboard" : (context) => const OnboardScreen(),
        "/login" : (context) =>  const LoginScreen(),
        "/signup" : (context) =>  const SignupScreen(),
    };

  static String initialRoute(bool? isOnBoard) => (isOnBoard==null) ? "/onboard" : "/login";
}
