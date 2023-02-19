// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../model/angle_model.dart';

enum AppType {admin , reception}


class Utils {


  static void showToastMessage(text,{isError = true, isInfo = false, isSuccess=false}) {
    Color color = Colors.red;
    if(isInfo) { color = Colors.orangeAccent; }
    else if(isSuccess) { color = Colors.green; }

    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: color.withOpacity(0.92),
        textColor: Colors.white,
        fontSize: 13.0
    );
  }

  static Map<int, Map> getPoseAngles({
    required lShoulder, required rShoulder, required lElbow, required rElbow,
    required lWaist, required rWaist, required lKnee, required rKnee,
    required lShoulderDir, required rShoulderDir, required lElbowDir, required rElbowDir,
    required lWaistDir, required rWaistDir, required lKneeDir, required rKneeDir,
  }) {
    return {
      11: Angle(11, lShoulder, lShoulderDir).toDatabase(),
      13: Angle(13, lElbow, lElbowDir).toDatabase(),
      12: Angle(12, rShoulder, rShoulderDir).toDatabase(),
      14: Angle(14, rElbow, rElbowDir).toDatabase(),
      23: Angle(23, lWaist, lWaistDir).toDatabase(),
      25: Angle(25, lKnee, lKneeDir).toDatabase(),
      24: Angle(24, rWaist, rWaistDir).toDatabase(),
      26: Angle(26, rKnee, rKneeDir).toDatabase(), };
  }



  static String formatCompleteDate(date) {
    if(date == null) return "";
    //return date.toString().substring(0,16).replaceAll("-", "/").replaceFirst(" ", "  ");
    return "${formatDate(date)}  ${formatHour(date)}";
  }

  static String formatDate(date) {
    if(date == null) return "";
    return date.toString().substring(0,10).replaceAll("-", "/").replaceFirst(" ", "  ");
  }

  static String formatHour(DateTime? date) {
    if(date == null) return "";

    final int hour;   final String min;   final String time;

    if(date.hour > 0 && date.hour < 12) time = "am";  else time = "pm";

    if(date.hour > 12)    hour = date.hour - 12;
    else if(date.hour == 0)   hour = 12;
    else    hour = date.hour;

    if(date.minute.toString().length < 2) min = "0${date.minute}";
    else min = date.minute.toString();

    return "$hour:$min$time";
  }

  static String formatSecsToMins(int seconds) {
    final minutes  = (seconds/60).ceil();
    return minutes.toString();
  }

  static bool isInDateRange(DateTime date , DateTimeRange range) {
    return (date.isBefore(range.end) && date.isAfter(range.start));
  }

  static String getDayString() {
    List<String> days =["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];
    return days[DateTime.now().weekday-1];
  }


  static Future isConnected() async {
    try {
      var result = await InternetAddress.lookup("google.com");
      if(result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    }
    on SocketException catch(_) {
      return false;
    }

  }


  static String capitalizeText(String text, {getFirst = false}) {
    final String result;

    List<String> textArray = text.trim().split(" ").map((word) {
      return word.replaceRange(0, 1, word[0].toUpperCase());
    }).toList();

    result = textArray.join(" ");

    return (getFirst) ? textArray[0] : result;
  }

  static String formatSeconds(int totalSeconds) {
    double minutes = totalSeconds / 60;
    int minutesInt = minutes.floor();
    int secondsInt = ((minutes - minutesInt.toDouble() ) * 60).toInt();
    String minutesText = ("$minutesInt".length > 1) ? "$minutesInt" : "0$minutesInt";
    String secondsText = ("$secondsInt".length > 1) ? "$secondsInt" : "0$secondsInt";
    return "$minutesText:$secondsText";
  }

}





// static void setLastRemoteReadDate(List items) {
//   int max = getLastRemoteReadDate().millisecondsSinceEpoch;
//
//   for(var item in items) {
//     if(item.sentAt.millisecondsSinceEpoch > max) max = item.sentAt.millisecondsSinceEpoch;
//   }
//
//   final date = DateTime.fromMillisecondsSinceEpoch(max);
//   LocalDBApi.saveTo(StringConsts.settingsKey, StringConsts.settingsLastRemoteReadKey, date);
// }
//
// static DateTime getLastRemoteReadDate() {
//   DateTime? lastRead = LocalDBApi.getFrom(StringConsts.settingsKey,
//       StringConsts.settingsLastRemoteReadKey);
//
//   lastRead ??= DateTime(2023,1,1);
//
//   return lastRead;
// }
//
// static void setLastRemoteWriteDate() {
//   LocalDBApi.saveTo(StringConsts.settingsKey, StringConsts.settingsLastRemoteWriteKey, DateTime.now());
// }
//
// static DateTime getLastRemoteWriteDate() {
//   DateTime? lastWrite = LocalDBApi.getFrom(StringConsts.settingsKey,
//       StringConsts.settingsLastRemoteWriteKey);
//
//   lastWrite ??= DateTime(2023,1,1);
//
//   return lastWrite;
// }
//
// static void setLastRemoteDeleteDate() {
//   LocalDBApi.saveTo(StringConsts.settingsKey, StringConsts.settingsLastRemoteDeleteKey, DateTime.now());
// }
//
// static DateTime getLastRemoteDeleteDate() {
//   DateTime? lastWrite = LocalDBApi.getFrom(StringConsts.settingsKey,
//       StringConsts.settingsLastRemoteDeleteKey);
//
//   lastWrite ??= DateTime(2023,1,1);
//
//   return lastWrite;
// }
//
//