// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:onboarding/Onboard/View/Onboard.dart';
import 'package:onboarding/login/view/login.dart';
import 'package:onboarding/onboard/model/onboard_model.dart';
import '../../signup/view/signup.dart';
import '../styles/AppStyles.dart';
import 'string_consts.dart';
import 'package:path/path.dart';

class AppConsts {
  //Onboard
  static final onBoard = List.generate( 
    3,
    (i) => OnboardModel(
    image: imagesPath+images[i],
    title: titles[i],
    caption: captions[i]
    )
  );
  
  static dynamic routes(context) => {
    "/onboard" : (context) => const OnboardScreen(),
    "/login" : (context) =>  const LoginScreen(),
    "/signup" : (context) =>  const SignupScreen(),
  };

  static String initialRoute(bool? isOnBoard) => (isOnBoard==null) ? "/onboard" : "/login";

  static const signupImage = "${imagesPath}signup.png";

  static DefaultTextField ({
    required keyboardType,
    required placeholder,
    required icon,
    required controller,
    required pattern,
    required errorMessage,
    obscure = false,
  })
  {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                  color: AppStyles.primaryColor.withOpacity(0.39),
                  offset: const Offset(0, 4),
                  blurRadius: 10
              )
            ]
        ),
        child: TextFormField(
          keyboardType: keyboardType ?? TextInputType.text,
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: placeholder,
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: Icon(icon),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          validator: (text) {
            if(pattern.hasMatch(text)) {
              return null;
            }
            else {
              return errorMessage;
            }
          },
        ),
      ),
    );
  }

  static DefaultButton({required text, onPressed,double size= 15, double elevation =0}) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: AppStyles.primaryColorDarker,
      textColor: Colors.white,
      splashColor: Colors.blue,
      elevation: elevation,
      child: Padding(
        padding: EdgeInsets.all(size/2),
        child: Text(
          text,
          style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w700
          ),
        ),
      ),
    );
  }
}
