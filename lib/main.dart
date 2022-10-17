import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/Onboard/View/Onboard.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Box database = await Hive.openBox("onboard");
  bool? isOnBoard = database?.get('isOnBoard');
  print("isOnboard: " + isOnBoard.toString());
  Bloc.observer = MyBlocObserver();
  runApp(MyApp(isOnBoard : isOnBoard));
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
      initialRoute: AppConsts.initialRoute(isOnBoard) ,
      routes: AppConsts.routes(context),
      home: const OnboardScreen(),
    );
  }
}
