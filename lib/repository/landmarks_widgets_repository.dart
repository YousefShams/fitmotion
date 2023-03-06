import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../shared/styles/AppStyles.dart';
import '../view/exercise_view/components/exercise_circle_landmark.dart';
import '../view/exercise_view/components/exercise_line_landmark.dart';


class LandmarksWidgetsRepository {

  List<Widget> generateLandmarkCircleWidgets(landmarks, height, width, Map<int,Angle> angles,Map<int,AngleResult> results) {
    return List.generate(landmarks.length, (i) =>
      ExerciseCircleLandmark(
        landmark: landmarks[i], radius: AppStyles.landmarkCircleSize, sWidth: width, sHeight: height,
        content: /*results[i]?.accuracyPercentage.round().toString() ?? " ",*/results[angles[i]?.index]?.status.name ?? " "
        //content: results[angles[i]?.index]?.status.name ?? " ",
      )
    );
  }


  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks, height, width,
      Map<int,AngleResult> anglesResults) {

    List<Widget> lines = [];
    Map<int,bool> errors;
    bool isNoErrors = false;


    if(anglesResults.isNotEmpty) {
      errors = anglesResults.map((key, res) => MapEntry(key, res.isError));
      isNoErrors = !errors.containsValue(true);
    }

    else {
      errors = anglesResults.map((key, res) => MapEntry(key, true));
    }


    for(List part in ExerciseConsts.partsToDraw) {
      if(part[1] >= landmarks.length-1) continue;

      bool? isError = (part[1]==12 || part[1]==23 ||part[1]==24) ? false : errors[part[0]];
      isError = (isError == null) ? true : isError;

      lines.add(
          ExerciseLineLandmark(
            width: width,
            height: height,
            x1: landmarks[part[0]].x,
            x2: landmarks[part[1]].x,
            y1: landmarks[part[0]].y,
            y2: landmarks[part[1]].y,
            color: (isNoErrors) ? AppStyles.perfectPoseColor : (isError) ? AppStyles.wrongColor : AppStyles.correctColor,
          ));
    }

    return lines.toList();
  }

  // List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks, height, width,
  //     Map<int,AngleResult> anglesResults, Map<int,AngleResult> hAnglesResults) {
  //
  //   List<Widget> lines = [];
  //   Map<int,bool> errors;
  //   Map<int,bool> hErrors;
  //   bool isNoErrors = false;
  //   bool isNoHErrors = false;
  //
  //
  //   if(anglesResults.isNotEmpty) {
  //     errors = anglesResults.map((key, res) => MapEntry(key, res.isError));
  //     hErrors = hAnglesResults.map((key, res) => MapEntry(key, res.isError));
  //     isNoErrors = !errors.containsValue(true);
  //     isNoHErrors = !hErrors.containsValue(true);
  //   }
  //
  //   else {
  //     errors = anglesResults.map((key, res) => MapEntry(key, true));
  //     hErrors = hAnglesResults.map((key, res) => MapEntry(key, true));
  //   }
  //
  //
  //   for(List part in ExerciseConsts.partsToDraw) {
  //     if(part[1] >= landmarks.length-1) continue;
  //
  //     bool? isError = (part[1]==12 || part[1]==23 ||part[1]==24) ? false : errors[part[0]];
  //     bool? isHError = (part[1]==12 || part[1]==23 ||part[1]==24) ? false : hErrors[part[0]];
  //     isError = (isError == null) ? true : isError;
  //     isHError = (isHError == null) ? false : isHError;
  //
  //     lines.add(
  //         ExerciseLineLandmark(
  //           width: width,
  //           height: height,
  //           x1: landmarks[part[0]].x,
  //           x2: landmarks[part[1]].x,
  //           y1: landmarks[part[0]].y,
  //           y2: landmarks[part[1]].y,
  //           //color: (isNoErrors) ? AppStyles.perfectPoseColor : (isError) ? AppStyles.wrongColor : AppStyles.correctColor,
  //           color: (isNoErrors && isNoHErrors) ? AppStyles.perfectPoseColor : (isError||isHError) ? AppStyles.wrongColor : AppStyles.correctColor,
  //         ));
  //   }
  //
  //   return lines.toList();
  // }
}
