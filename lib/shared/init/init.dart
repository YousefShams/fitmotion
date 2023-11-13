import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:onboarding/repository/notification_repository.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import '../../data/local/local_api.dart';
import '../../firebase_options.dart';


Future initApp() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await LocalApi.init();
  await NotificationRepository.initialize();
  await NotificationRepository.scheduleNotification();
  await TtsRepository.initialize();
  await AudioService.initialize();
  (await Hive.openBox(DBKeys.settingsBoxKey)).clear();
}