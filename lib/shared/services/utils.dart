// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:onboarding/model/activity_model.dart';
import '../../data/exercises/fitness_data.dart';
import '../../data/exercises/poses_data.dart';
import '../../model/angle_model.dart';
import '../../model/fitness_activity_model.dart';
import '../../model/yoga_activity_model.dart';
import '../constants/assets_data.dart';

class Utils {


  static void showToastMessage(text,{isError = true, isInfo = false, isSuccess=false, long = true}) {
    Color color = Colors.red;
    if(isInfo) { color = Colors.orangeAccent; }
    else if(isSuccess) { color = Colors.green; }

    Fluttertoast.showToast(
        msg: isError ? formatError(text) : text,
        toastLength: (long) ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: color.withOpacity(0.92),
        textColor: Colors.white,
        fontSize: 13.0
    );
  }

  static Map<int, Map?> getPoseAngles({
    required double? lShoulder, required double? rShoulder, required double? lElbow, required double? rElbow,
    required double? lWaist, required double? rWaist, required double? lKnee, required double? rKnee,
  }) {
    return {
      11: (lShoulder==null) ? null : Angle(11, lShoulder).toDatabase(),
      13: (lElbow==null) ? null : Angle(13, lElbow,).toDatabase(),
      12: (rShoulder==null) ? null : Angle(12, rShoulder).toDatabase(),
      14: (rElbow==null) ? null : Angle(14, rElbow, ).toDatabase(),
      23: (lWaist==null) ? null : Angle(23, lWaist, ).toDatabase(),
      25: (lKnee==null) ? null : Angle(25, lKnee, ).toDatabase(),
      24: (rWaist==null) ? null : Angle(24, rWaist, ).toDatabase(),
      26: (rKnee==null) ? null : Angle(26, rKnee, ).toDatabase(),
    };
  }


  static List<List<Activity>> loadExercises(_) {
    List<List<Activity>> exercises = [];
    exercises.add(YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList());
    exercises.add(FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList());
    return exercises;
  }

  static List<Activity> getPosesFromNames(List<String> poseNames) {
    final yoga = YogaExercisesData.map((pose) => YogaActivity.fromDatabase(pose)).toList();
    final fitness = FitnessExercisesData.map((exercise) => FitnessActivity.fromDatabase(exercise)).toList();
    final allPoses =  [...yoga, ...fitness];

    List<Activity> recommendedPoses = [];

    for (var poseName in poseNames) {
      for (Activity pose in allPoses) {
        if(poseName.toLowerCase() == pose.name.toLowerCase()) recommendedPoses.add(pose);
      }
    }

    return recommendedPoses;
  }

  static String getUserImagePath(String? imgPath, String gender, {bool large=true}) {

    if(imgPath==null) {
      return AssetsData.profileImageUrls[gender.toLowerCase()][large ? "large" : "small"];
    }

    else return imgPath;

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

  static String formatError(String error) {
    final index = error.indexOf("]");
    if(index != -1) return error.substring(index+2);
    return error;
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

  static String capitalizeText(String text, {getFirst = false, getFirstAndSecond=false}) {
    final String result;

    List<String> textArray = text.trim().split(" ").map((word) {
      return word.replaceRange(0, 1, word[0].toUpperCase());
    }).toList();

    result = textArray.join(" ");

    if(getFirst) return textArray[0];
    else if(getFirstAndSecond || (getFirst && getFirstAndSecond)) {
      if(textArray.length > 1) return "${textArray[0]} ${textArray[1]}";
      else return textArray[0];
    }
    else {
      return result;
    }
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