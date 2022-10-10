import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'Onboard/View/Onboard.dart';

void main() async {
  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      home: const Onboard(),
    );
  }
}
