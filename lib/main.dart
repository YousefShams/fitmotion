import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/components/fade_page_transition.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:onboarding/view/onboard_view/onboard.dart';
import 'package:onboarding/view/signup_view/signup.dart';
import 'firebase_options.dart';
// ignore: unused_import
import 'package:tflite/tflite.dart';


void main() async {

  // This ensures that every line before runApp() is executed completely before running runApp
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing some services
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();

  String initialRoute = await AppRoutes.initialRoute();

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
      onGenerateRoute: AppRoutes.onGenerateRoute,
      home: SignupScreen(),
      //onGenerateInitialRoutes: (_)=> [FadeSlideTransition(AppRoutes.routes[initialRoute]!)] ,
    );
  }
}
