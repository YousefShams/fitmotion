import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'Onboard/View/Onboard.dart';
import 'firebase_options.dart';
import 'dart:math';
import 'package:tflite/tflite.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();

  Box database = await Hive.openBox("onboard");
  bool? isOnBoard = database.get('isOnBoard');

  //String? res =await Tflite.loadModel(model: "assets/posenet_mv1_075_float_from_checkpoints.tflite");


  //runApp(MyApp(isOnBoard : isOnBoard));
  runApp(MyApp(isOnBoard : true));
}


class MyApp extends StatelessWidget {
  bool? isOnBoard;
  MyApp({required this.isOnBoard,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      //initialRoute: AppConsts.initialRoute(isOnBoard) ,
      routes: AppConsts.routes(context),
      home: const OnboardScreen(),
    );
  }
}
