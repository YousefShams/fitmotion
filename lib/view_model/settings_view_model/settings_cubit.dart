// ignore_for_file: non_constant_identifier_names
import 'dart:math';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/notification_repository.dart';
import 'package:onboarding/repository/tts_repository.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/services/utils.dart';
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

  //EVENTS
  Future getLocalSettings() async {
    emit(SettingsLoadingState());
    final settingsMap = await localApi.getAllData(DatabaseKeys.settingsBoxKey);

    allowNotifications =
        settingsMap[DatabaseKeys.allowNotificationsKey] ?? true;
    restTime =
        settingsMap[DatabaseKeys.restSecondsKey] ?? ExerciseConsts.restTime;
    countdownTime = settingsMap[DatabaseKeys.countdownSecondsKey] ??
        ExerciseConsts.countdownTime;
    final reminderTime = settingsMap[DatabaseKeys.reminderTimeKey];
    chosenReminderTime =
    (reminderTime == null) ? const TimeOfDay(hour: 12, minute: 0) : TimeOfDay(
        hour: reminderTime["hour"], minute: reminderTime["minute"]);

    emit(SettingsSuccessState());
  }

  void toggleNotification(bool result) {
    allowNotifications = result;
    emit(SettingsSuccessState());
  }

  Future updateReminderTime(context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    chosenReminderTime = pickedTime ?? chosenReminderTime;
    print("chosenReminderTime :${chosenReminderTime.hour}");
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
    if (!allowNotifications) {
      await NotificationRepository.clearNotifications();
    }

    else {
      await NotificationRepository.scheduleNotification(
          reminderHour: chosenReminderTime.hour, reminderMins: chosenReminderTime.minute, forceSchedule: true);
    }
  }

  Future onSave(BuildContext passedContext) async {
    await handleNotificationsOnSave();

    final settingMap = {
      DatabaseKeys.reminderTimeKey: {"hour": chosenReminderTime.hour,
        "minute": chosenReminderTime.minute},
      DatabaseKeys.allowNotificationsKey: allowNotifications,
      DatabaseKeys.restSecondsKey: restTime,
      DatabaseKeys.countdownSecondsKey: countdownTime
    };

    await localApi.saveData(value: settingMap,
        databaseName: DatabaseKeys.settingsBoxKey);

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