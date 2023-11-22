import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:onboarding/model/correction_landmark.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import 'package:onboarding/shared/styles/app_styles.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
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
      List<CorrectionLandmark> correctedLandmarks, height, width,
      Map<int,AngleResult> anglesResults, bool guideVisible, int factor, frameDimensions) {

    landmarks = getUiLandmarks(landmarks, frameDimensions);

    width = (guideVisible) ? width/factor : width;
    height = (guideVisible) ? height/factor : height;

    List<Widget> lines = [];

    for(List<int> part in ExerciseConsts.partsToDraw) {
      if(part[1] >= landmarks.length-1) continue;
      if(correctedLandmarks.any((cL) => (cL.prevIndex==part[0] && cL.currentIndex==part[1])
        || (cL.currentIndex==part[0] && cL.currentIndex+2==part[1]))) continue;

      lines.add(
        ExerciseLineLandmark(
          width: width,
          height: height,
          x1: landmarks[part[0]].x,
          y1: landmarks[part[0]].y,
          x2: landmarks[part[1]].x,
          y2: landmarks[part[1]].y,
          color: _getLandmarkLineColor(part, anglesResults),
        )
      );
    }

    correctedLandmarks = correctedLandmarks.map((e) =>
      CorrectionLandmark(getUiLandmarks([e.landmark], frameDimensions).first)).toList();

    for(int i = 0; i < correctedLandmarks.length; i++) {

      final Landmark previousLandmark = correctedLandmarks.firstWhereOrNull(
         (cL) => cL.currentIndex== correctedLandmarks[i].prevIndex)?.landmark ??
          landmarks[correctedLandmarks[i].prevIndex];

      lines.add(
          ExerciseLineLandmark(
            width: width,
            height: height,
            x1: previousLandmark.x,
            y1: previousLandmark.y,
            x2: correctedLandmarks[i].landmark.x,
            y2: correctedLandmarks[i].landmark.y,
            color: AppStyles.correctionColor,
          )
      );

    }

    return lines.toList();
  }

  Color _getLandmarkLineColor(List<int> part,  Map<int,AngleResult> anglesResults) {
    if(part[1]==12 || part[1]==23 ||part[1]==24) {
      return AppStyles.bodyColor;
    }
    else {
      final accuracy = anglesResults[part[0]]?.accuracyPercentage?.round()??0;
      return AppStyles.colorList[accuracy];
    }
  }

}

