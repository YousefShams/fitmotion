import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../shared/styles/AppStyles.dart';
import '../view/exercise_view/components/exercise_circle_landmark.dart';
import '../view/exercise_view/components/exercise_line_landmark.dart';


class LandmarksWidgetsRepository {

  // List<Widget> generateLandmarkCircleWidgets(landmarks, height, width, Map<int,Angle> angles,
  //     Map<int,AngleResult> results, bool guideVisible) {
  //
  //   if(guideVisible) return [];
  //
  //   return List.generate(landmarks.length, (i) =>
  //     ExerciseCircleLandmark(
  //       landmark: landmarks[i], radius: 0, sWidth: width, sHeight: height,
  //       //content: angles[i]?.value.round() ?? " ",
  //       //content: (results[angles[i]?.index]?.status.name[0].toUpperCase() ?? " ")+(angles[i]?.value.round().toString() ?? " "),
  //       content: results[i]?.accuracyPercentage?.round().toString() ?? " ",
  //     )
  //   );
  // }
  List<Landmark> getUiLandmarks(List<Landmark> landmarks ,frameDimensions) {
    List<Landmark> uiLandmarks = [];
    for (var landmark in landmarks) {
      uiLandmarks.add(
          Landmark(
              landmark.x / frameDimensions["width"] ,
              landmark.y/ frameDimensions["height"],
              landmark.z, landmark.type, landmark.index,
              landmark.accuracy
          )
      );
    }
    return uiLandmarks.toList();
  }


  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks,
      height, width, Map<int,AngleResult> anglesResults, bool guideVisible, int factor, frameDimensions) {

    landmarks = getUiLandmarks(landmarks, frameDimensions);
    width = (guideVisible) ? width/factor : width;
    height = (guideVisible) ? height/factor : height;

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
        )
      );
    }

    return lines.toList();
  }

}
