import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/repository/notification_repository.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import '../../data/local/local_api.dart';
import '../../firebase_options.dart';
import 'package:onboarding/shared/observer/bloc_observer.dart';
import 'package:bloc/bloc.dart';


Future initApp() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await LocalApi.init();
  await NotificationRepository.initialize();
  await NotificationRepository.scheduleNotification();
  await TtsRepository.initialize();
  await AudioService.initialize();
  Bloc.observer = MyBlocObserver();
}