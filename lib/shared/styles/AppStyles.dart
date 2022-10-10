// ignore_for_file: file_names

import 'package:flutter/material.dart';

class AppStyles {
  //App Light and Dark Modes
  static lightTheme(context) => ThemeData(
      backgroundColor: Colors.white,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: "Poppins");

  static darkTheme(context) => ThemeData(
      backgroundColor: Colors.black,
      scaffoldBackgroundColor: Colors.black,
      fontFamily: "Poppins",
      textTheme: Theme.of(context)
          .textTheme
          .apply(displayColor: Colors.white, bodyColor: Colors.white));

  //Onboard
  static onboardTitle(context) {
    return Theme.of(context)
        .textTheme
        .headline4
        ?.copyWith(color: Colors.grey[700], fontWeight: FontWeight.w700);
  }

  static onboardCaption(context) {
    return Theme.of(context)
        .textTheme
        .headline6
        ?.copyWith(fontWeight: FontWeight.w300);
  }

  static onboardButton() {
    return const TextStyle(fontSize: 25, fontWeight: FontWeight.w700);
  }
}
