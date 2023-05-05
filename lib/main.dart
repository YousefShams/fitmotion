import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/repository/notification_repository.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/components/page_transition.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'data/local/local_api.dart';
import 'firebase_options.dart';


void main() async {
  // This ensures that every line before runApp() is executed completely before running runApp
  WidgetsFlutterBinding.ensureInitialized();

  //Initializing some services
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await LocalApi.init();
  await NotificationRepository.initialize();
  await NotificationRepository.scheduleNotification();
  await TtsRepository.initialize();
  await AudioService.initialize();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  Bloc.observer = MyBlocObserver();

  //Initializing the initial route
  String initialRoute = await AppRoutes.initialRoute();

  runApp(MyApp(initialRoute));


}


class MyApp extends StatelessWidget {

  final String initialRoute;
  const MyApp(this.initialRoute,{Key? key,}) : super(key: key);

  dynamic getInitialPage() => PageTransition(AppRoutes.screens[initialRoute]!);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme(context),
      darkTheme: AppStyles.darkTheme(context),
      themeMode: ThemeMode.light,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      onGenerateInitialRoutes: (_) => [ getInitialPage() ],
    );
  }

}

