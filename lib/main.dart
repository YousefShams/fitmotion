import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/login/view/login.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tflite/tflite.dart';
import 'onboard/view/onboard.dart';
import 'firebase_options.dart';
import 'main/view/main_app.dart';

void main() async {

  // This ensures that every line before runApp() is executed completely before running runApp
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing some services
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();

  //Opening database and get some data from it
  Box database = await Hive.openBox("user");
  bool? isOnBoard = database.get('isOnBoard');
  bool? isSignedUp = database.get('isSignedUp');
  bool? isSignedIn = database.get('isSignedIn');
  print("$isOnBoard $isSignedUp $isSignedIn");

  //String? result =await Tflite.loadModel(model: "assets/posenet_mv1_075_float_from_checkpoints.tflite");
  runApp(MyApp(isOnBoard : isOnBoard, isSignedUp: isSignedUp, isSignedIn: isSignedIn,));
}


class MyApp extends StatelessWidget {

  final bool? isOnBoard;
  final bool? isSignedUp;
  final bool? isSignedIn;

  const MyApp({required this.isOnBoard, required this.isSignedUp, required this.isSignedIn, Key? key }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      initialRoute: AppConsts.initialRoute(isOnBoard, isSignedUp, isSignedIn) ,
      routes: AppConsts.routes(context),
      home: LoginScreen()//MainScreen()//const OnboardScreen(),
    );
  }
}
