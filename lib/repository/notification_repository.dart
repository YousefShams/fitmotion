import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_latest;


class NotificationRepository {

  static const dailyNotificationHour = 12;
  static const dailyNotificationTitle = 'Ready for getting fit?';
  static const dailyNotificationBody = 'It\'s the time for your daily exercises, get ready!';
  static final localApi = LocalApi();


  static FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future initialize() async {
    const androidInit = AndroidInitializationSettings("mipmap/launcher_icon");
    const iosInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);
    await notificationsPlugin.initialize(initSettings);
  }

  static Future scheduleNotification({int reminderHour = dailyNotificationHour,
    int reminderMins = 0, bool forceSchedule = false}) async {

    final pendingNotifications = await notificationsPlugin.pendingNotificationRequests();
    print("pendingNotifications: ${pendingNotifications.length}");

    dynamic allowNotifications = await localApi.getData(databaseName: DatabaseKeys.settingsBoxKey,
        id: DatabaseKeys.allowNotificationsKey);
    allowNotifications = (allowNotifications==null) ? true : allowNotifications;

    if(allowNotifications && (pendingNotifications.isEmpty || forceSchedule)) {

      const androidDetails = AndroidNotificationDetails('channelId','channelName');
      const iOSDetails = DarwinNotificationDetails();
      const notificationDetails = NotificationDetails(android: androidDetails, iOS: iOSDetails);

      tz_latest.initializeTimeZones();
      final nowLocal = DateTime.now().timeZoneOffset;
      final minsOffset = nowLocal.isNegative ? -1 * nowLocal.inMinutes.abs() : nowLocal.inMinutes;
      final now = DateTime.now();
      final scheduleTime = tz.TZDateTime.from(DateTime(now.year,now.month,now.day,reminderHour,reminderMins), tz.local);

      debugPrint(scheduleTime.toString());

      await notificationsPlugin.zonedSchedule(
          0,
          dailyNotificationTitle,
          dailyNotificationBody,
          scheduleTime,
          notificationDetails,
          androidAllowWhileIdle: true,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.wallClockTime,
          matchDateTimeComponents: DateTimeComponents.time
      );
    }
  }


  static Future clearNotifications() async {
    await notificationsPlugin.cancelAll();
  }
}
