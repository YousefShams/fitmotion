import 'dart:ui';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:fitmotion/repository/notification_repository.dart';
import 'package:fitmotion/repository/tts_repository.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import '../../data/local/local_api.dart';
import '../../firebase_options.dart';


Future initApp() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };


  await MobileAds.instance.initialize();
  await Hive.initFlutter();
  await LocalApi.init();
  await NotificationRepository.initialize();
  await NotificationRepository.scheduleNotification();
  await TtsRepository.initialize();
  await AudioService.initialize();
}