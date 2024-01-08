// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously
import 'dart:math';
import 'package:fitmotion/main.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/repository/notification_repository.dart';
import 'package:fitmotion/shared/constants/database_keys.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import 'package:fitmotion/view_model/settings_view_model/settings_states.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/local/local_api.dart';
import '../../repository/user_repository.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final LocalApi localApi;
  final UserRepository _userRepo;
  SettingsCubit(this.localApi, this._userRepo) : super(SettingsInitialState());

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
  final labels = {1 : "\n Low $qtStr\nMax $spStr\n", 2: "\n High $qtStr\nMedium $spStr \n", 3: "Max $qtStr\nLowest $spStr"};

  //EVENTS
  Future getLocalSettings() async {
    emit(SettingsLoadingState());
    final settingsMap = localApi.getAllData(DBKeys.settingsBoxKey);
    allowNotifications = settingsMap[DBKeys.allowNotificationsKey] ?? true;
    restTime = settingsMap[DBKeys.restSecondsKey] ?? ExerciseConsts.restTime;
    countdownTime = settingsMap[DBKeys.countdownSecondsKey] ?? ExerciseConsts.countdownTime;
    final reminderTime = settingsMap[DBKeys.reminderTimeKey];
    chosenReminderTime = (reminderTime == null) ? const TimeOfDay(hour: 12, minute: 0)
        : TimeOfDay(hour: reminderTime["hour"], minute: reminderTime["minute"]);

    cameraQuality = settingsMap[DBKeys.cameraQualityKey] ?? ExerciseConsts.defaultCameraQuality;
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

  Future deleteUserAccount() async {
    try {
      navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.signupRoute, (_)=>false);
      await _userRepo.deleteUser();
    }
    catch(e) {
      Utils.showToastMessage("Some error occurred");
    }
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