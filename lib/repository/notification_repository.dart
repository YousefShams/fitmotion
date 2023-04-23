import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_latest;


class NotificationRepository {

  static FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();
  static const dailyNotificationHour = 12;

  static Future initialize() async {
    const androidInit = AndroidInitializationSettings("mipmap/launcher_icon");
    const iosInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);
    await notificationsPlugin.initialize(initSettings);
  }

  static Future scheduleNotification() async {

    const androidDetails = AndroidNotificationDetails(
      'channelId',
      'channelName',
    );
    const iOSDetails = DarwinNotificationDetails();

    const notificationDetails = NotificationDetails(android: androidDetails, iOS: iOSDetails);
    tz_latest.initializeTimeZones();

    final now = tz.TZDateTime.now(tz.local);
    final nowLocal = DateTime.now().timeZoneOffset;
    final minsOffset = nowLocal.isNegative ? -1 * nowLocal.inMinutes.abs() : nowLocal.inMinutes;
    final scheduleTime = tz.TZDateTime(tz.local, now.year, now.month, now.day, dailyNotificationHour+24, 0-minsOffset);
    print(scheduleTime);

    await notificationsPlugin.zonedSchedule(
        0,
        'Ready for getting fit?',
        'It\'s the time for your daily exercises, get ready!,',
        scheduleTime,
        notificationDetails,
        androidAllowWhileIdle: false,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time
    );
  }
}
