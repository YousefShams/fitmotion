// ignore_for_file: file_names, depend_on_referenced_packages, non_constant_identifier_names

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/onboard/model/onboard_model.dart';
import 'package:path/path.dart';
import 'string_consts.dart';

class AppConsts {
  //Onboard
  static final onBoard = List.generate( 
    3, (i) => OnboardModel(
    image: File(imagesPath+images[i]),
    title: titles[i],
    caption: captions[i])
  );
  
  
  static Widget LoadingScreen() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Lottie.file(File(imagesPath + "loading.json")),
      ),
    );
  }

}
