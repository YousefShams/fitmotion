import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tflite/tflite.dart';
import 'Onboard/View/Onboard.dart';
import 'firebase_options.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();

  Box database = await Hive.openBox("user");
  bool? isOnBoard = database.get('isOnBoard');
  String? userId = database.get('id');

  //String? res =await Tflite.loadModel(model: "assets/posenet_mv1_075_float_from_checkpoints.tflite");

  runApp(MyApp(isOnBoard : isOnBoard, userId: userId,));
}


class MyApp extends StatelessWidget {
  bool? isOnBoard;
  String? userId;
  MyApp({required this.isOnBoard, required this.userId, Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      initialRoute: AppConsts.initialRoute(isOnBoard, userId) ,
      routes: AppConsts.routes(context),
      home: const OnboardScreen(),
    );
  }
}
