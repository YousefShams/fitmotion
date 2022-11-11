import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:onboarding/signup/model/user_model.dart';
import 'package:tflite/tflite.dart';
import 'coaches/view/coaches.dart';
import 'firebase_options.dart';


void main() async {

  // This ensures that every line before runApp() is executed completely before running runApp
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing some services
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();



  String initialRoute = await AppConsts.initialRoute();
  //String? result =await Tflite.loadModel(model: "assets/posenet_mv1_075_float_from_checkpoints.tflite");
  runApp(MyApp(initialRoute));
}


class MyApp extends StatelessWidget {

  final String initialRoute;
  const MyApp(this.initialRoute,{Key? key,}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      initialRoute: initialRoute,
      routes: AppConsts.routes(context),
      //home: CoachesScreen()//MainScreen()//const OnboardScreen(),
    );
  }
}
