// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/notification_repository.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/audio_service.dart';
import 'package:onboarding/view_model/settings_view_model/settings_states.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/local/local_api.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final LocalApi localApi;

  SettingsCubit(this.localApi) : super(SettingsInitialState());

  static SettingsCubit get(context) => BlocProvider.of(context);


  //Variables
  late bool allowNotifications;
  late TimeOfDay chosenReminderTime;
  late int restTime;
  late int countdownTime;
  late int cameraQuality = 1;
  bool notificationUpdated = false;
  late double yogaVolume;
  late double fitnessVolume;
  static String qtStr = "Quality Detection";   static String spStr = "Speed Detection";
  final labels = {1 : "Low $qtStr\nMax $spStr", 2: "High $qtStr\nMedium $spStr", 3: "Max $qtStr\nLowest $spStr"};

  //EVENTS
  Future getLocalSettings() async {
    emit(SettingsLoadingState());
    final settingsMap = await localApi.getAllData(DBKeys.settingsBoxKey);
    allowNotifications = settingsMap[DBKeys.allowNotificationsKey] ?? true;
    restTime = settingsMap[DBKeys.restSecondsKey] ?? ExerciseConsts.restTime;
    countdownTime = settingsMap[DBKeys.countdownSecondsKey] ?? ExerciseConsts.countdownTime;
    final reminderTime = settingsMap[DBKeys.reminderTimeKey];
    chosenReminderTime = (reminderTime == null) ? const TimeOfDay(hour: 12, minute: 0)
        : TimeOfDay(hour: reminderTime["hour"], minute: reminderTime["minute"]);

    cameraQuality = settingsMap[DBKeys.cameraQualityKey] ?? ExerciseConsts.cameraQuality;
    yogaVolume = settingsMap[DBKeys.yogaVolumeKey] ?? AudioService.defaultVolume;
    fitnessVolume = settingsMap[DBKeys.fitnessVolumeKey] ?? AudioService.defaultVolume/5;


    emit(SettingsSuccessState());
  }

  void toggleNotification(bool result) {
    allowNotifications = result;
    emit(SettingsSuccessState());
  }

  Future updateReminderTime(context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: chosenReminderTime,
    );
    chosenReminderTime = pickedTime ?? chosenReminderTime;
    if(pickedTime != null)  notificationUpdated = true;
    emit(SettingsSuccessState());
  }


  void updateRestSeconds({required bool isAdd}) {
    restTime = (isAdd) ? min(restTime + 1, 180) : max(0, restTime - 1);
    emit(SettingsSuccessState());
  }

  void updateCountdownTime({required bool isAdd}) {
    countdownTime = (isAdd) ? min(countdownTime + 1, 20) : max(0, countdownTime - 1);
    emit(SettingsSuccessState());
  }

  Future handleNotificationsOnSave() async {
    if(notificationUpdated) {
      if (!allowNotifications) {
        await NotificationRepository.clearNotifications();
      }

      else {
        await NotificationRepository.scheduleNotification(
            reminderHour: chosenReminderTime.hour, reminderMins: chosenReminderTime.minute, forceSchedule: true);
      }
    }
  }

  void updateCameraQuality(double value) {
    cameraQuality = value.toInt();
    emit(SettingsSuccessState());
  }

  void updateYogaVolume(double value) {
    yogaVolume = value;
    emit(SettingsSuccessState());
  }

  void updateFitnessVolume(double value) {
    print(value);
    fitnessVolume = value;
    emit(SettingsSuccessState());
  }

  Future onSave(BuildContext passedContext) async {
    await handleNotificationsOnSave();

    final settingMap = {
      DBKeys.reminderTimeKey: {"hour": chosenReminderTime.hour, "minute": chosenReminderTime.minute},
      DBKeys.allowNotificationsKey: allowNotifications,
      DBKeys.restSecondsKey: restTime,
      DBKeys.countdownSecondsKey: countdownTime,
      DBKeys.cameraQualityKey : cameraQuality,
      DBKeys.yogaVolumeKey: yogaVolume,
      DBKeys.fitnessVolumeKey: fitnessVolume
    };

    await localApi.saveData(value: settingMap,
        databaseName: DBKeys.settingsBoxKey);

    Navigator.pop(passedContext);
  }


  Future launchExternal(url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(
          Uri.parse(url),
          webViewConfiguration: const WebViewConfiguration(
              enableJavaScript: true
          ),
          mode: LaunchMode.externalApplication
      );
    }
  }
}