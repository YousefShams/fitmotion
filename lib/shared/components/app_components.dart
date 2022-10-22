// ignore_for_file: non_constant_identifier_names

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../constants/string_consts.dart';
import '../styles/AppStyles.dart';

class AppComponents {

  static Widget LoadingScreen() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Lottie.file(File("${imagesPath}loading.json")),
      ),
    );
  }

  static Widget Button({ required String text, required Function onPressed}) {
    return FloatingActionButton(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
      onPressed: () { onPressed(); },
      child: Text(
        text,
        style: AppStyles.textButtonStyle(),
      ) 
  );
  }

  static Widget defaultButton({
    required double width,
    required double height,
    required Function function,
    required String text,
    required TextStyle style,
    required BoxDecoration decoration,
  }) {
    return Center(
      child: Container(
        width: width,
        height: height,
        decoration: decoration,
        child: MaterialButton(
          onPressed: (){},
          child: Text(
            text,
            style: style,
          ),
        ),

      ),
    );
  }
}