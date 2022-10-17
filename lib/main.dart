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
  Bloc.observer = MyBlocObserver();
  bool isOnBoard = true;
  runApp(MyApp(isOnBoard : isOnBoard));
}

class MyApp extends StatelessWidget {
  late bool isOnBoard;
  MyApp({required this.isOnBoard,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      initialRoute: isOnBoard ? "/onboard" : "/login" ,
      routes: AppConsts.routes(context),
      home: const OnboardScreen(),
    );
  }
}
