// ignore_for_file: file_names, depend_on_referenced_packages

import 'dart:io';
import 'package:onboarding/Onboard/Model/onboard_model.dart';
import 'package:path/path.dart';
import 'StringConsts.dart';

class AppConsts {
  //Onboard
  static const imagesPath = "assets/images";
  static final onBoard = List.generate(
      3,
      (i) => OnboardModel(
          image: File(absolute(imagesPath, images[i])),
          title: titles[i],
          caption: captions[i]));
}
