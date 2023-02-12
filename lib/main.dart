import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/shared/components/fade_page_transition.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:onboarding/view/rest_view/rest.dart';
import 'data/local_api.dart';
import 'firebase_options.dart';

void main() async {

  // This ensures that every line before runApp() is executed completely before running runApp
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing some services
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await LocalApi.init();
  Bloc.observer = MyBlocObserver();

  //Initializing the initial route
  String initialRoute = await AppRoutes.initialRoute();

  runApp(MyApp(initialRoute));
}


class MyApp extends StatelessWidget {

  final String initialRoute;
  const MyApp(this.initialRoute,{Key? key,}) : super(key: key);

  dynamic getInitialPage() => SlidePageTransition(AppRoutes.screens[initialRoute]!);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      home: RestScreen(),
      //onGenerateRoute: AppRoutes.onGenerateRoute,
      //onGenerateInitialRoutes: (_) => [ getInitialPage() ],
    );
  }
}

