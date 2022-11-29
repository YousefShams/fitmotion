// ignore_for_file: file_names
import 'package:flutter/material.dart';


class AppStyles {

  //Primary Color
  static const primaryColor = Color.fromARGB(255, 22, 233, 143);
  static const primaryColorDarker = Color.fromARGB(255, 22, 210, 143);

  //Colors
  static const appBarShadowColor = Color.fromARGB(50, 0, 255, 150);
  static const navBarColor =  Color.fromARGB(255, 100, 250, 173);
  static const navBarActiveColor = Colors.transparent; //Color.fromARGB(170, 22, 233, 143);
  static const signupCircleColor = Color.fromARGB(255, 22, 255, 143);


  //App Light and Dark Modes
  static lightTheme(context) => ThemeData(
      primaryColor: primaryColor,
      errorColor: Colors.red,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        shadowColor: appBarShadowColor,
        backgroundColor: Colors.white,
        elevation: 20,
      ),
      colorScheme: ThemeData().colorScheme.copyWith(primary: primaryColorDarker),
      backgroundColor: Colors.white,
      shadowColor: primaryColor,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: "Poppins"
    );

  static darkTheme(context) => ThemeData(
      backgroundColor: Colors.black,
      scaffoldBackgroundColor: Colors.black,
      fontFamily: "Poppins",
      textTheme: Theme.of(context)
          .textTheme
          .apply(displayColor: Colors.white, bodyColor: Colors.white));



  //Onboard
  static onboardTitleStyle(context) {
    return TextStyle(
        color: Colors.grey[700],
        fontWeight: FontWeight.w700,
        fontSize: 30
    );
  }

  static onboardCaptionStyle(context) {
    return const TextStyle(
        fontWeight: FontWeight.w300,
        fontSize: 15
    );
  }

  static textButtonStyle() {
    return const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white);
  }



  //Signup

  static signupTitleStyle() {
    return const TextStyle(
      fontSize: 42,
      fontWeight: FontWeight.w700,
      shadows: [
        Shadow(
        color: AppStyles.primaryColor,
        offset: Offset(2, 2),
        blurRadius: 0
      )
      ]
    );
  }


  //Home
  static titleStyle({Color? color}) {
    return TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.w700,
        color: (color == null) ? color = Colors.black : color = color
    );
  }

  static boxShadow({Color? color}) {

    return [BoxShadow(
        color: (color != null) ? color.withOpacity(0.45) :
        primaryColorDarker.withOpacity(0.45),
        blurRadius: 15,
        offset: const Offset(4, 8)
    )];
  }
}
