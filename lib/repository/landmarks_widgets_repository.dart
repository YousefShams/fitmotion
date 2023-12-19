import 'package:collection/collection.dart';
import 'package:fitmotion/view/exercise_view/components/exercise_agility_part_landmark.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/model/correction_landmark.dart';
import 'package:fitmotion/shared/constants/exercise_constants.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import '../model/angle_result_model.dart';
import '../model/landmark_model.dart';
import '../view/exercise_view/components/exercise_circle_landmark.dart';
import '../view/exercise_view/components/exercise_line_landmark.dart';


class LandmarksWidgetsRepository {



  List<Widget> generateLandmarkCircleWidgets(List<Landmark> landmarks, height, width,
      Map<int,double> closeToEndPercentages, bool guideVisible,
      frameDimensions, ActivityType type) {

    if(guideVisible || landmarks.length < 33) return [];

    final uiLandmarks = getUiLandmarks(landmarks ,frameDimensions);
    final inactiveColor = type==ActivityType.yoga
        ? Colors.deepOrangeAccent.shade200 : Colors.white.withOpacity(0.9);

    return List.generate(ExerciseConsts.angleIndices.length, (i) =>
      ExerciseCircleLandmark(
        landmark: uiLandmarks[ExerciseConsts.angleIndices[i]], radius: 12,
        sWidth: width, sHeight: height,
        key: Key(i.toString()),
        inactiveProgressColor: inactiveColor,
        percentage: closeToEndPercentages[ExerciseConsts.angleIndices[i]] ?? 0,
      )
    );
  }

  List<Landmark> getUiLandmarks(List<Landmark> landmarks ,frameDimensions) {
    List<Landmark> uiLandmarks = [];
    for (var landmark in landmarks) {
      uiLandmarks.add(
          Landmark(
            landmark.x / frameDimensions["width"],
            landmark.y / frameDimensions["height"],
            landmark.z, landmark.type, landmark.index,
            landmark.accuracy
          )
      );
    }
    return uiLandmarks.toList();
  }


  List<Widget> generateLandmarkLineWidgets(List<Landmark> landmarks,
      List<CorrectionLandmark> correctedLandmarks, height, width,
      Map<int,AngleResult> anglesResults, bool guideVisible, int factor,
      frameDimensions) {

    landmarks = getUiLandmarks(landmarks, frameDimensions);
    width = (guideVisible) ? width/factor : width;
    height = (guideVisible) ? height/factor : height;

    List<Widget> lines = [];

    //DRAWING USER LINE LANDMARKS
    for(List<int> part in ExerciseConsts.partsToDraw) {
      if(part.last >= landmarks.length-1) continue;
      if(correctedLandmarks.any((cL) => (cL.prevIndex==part[0] && cL.currentIndex==part[1])
        || (cL.currentIndex==part[0] && cL.currentIndex+2==part[1]))) continue;

      lines.add(ExerciseLineLandmark(
          width: width,
          height: height,
          x1: landmarks[part[0]].x,
          y1: landmarks[part[0]].y,
          x2: landmarks[part[1]].x,
          y2: landmarks[part[1]].y,
          color: _getLandmarkLineColor(part, anglesResults),
        ));
    }



    //DRAWING CORRECTION LINE LANDMARKS
    correctedLandmarks = correctedLandmarks.map((e) =>
      CorrectionLandmark(getUiLandmarks([e.landmark], frameDimensions).first, e.prevIndex)).toList();

    for(int i = 0; i < correctedLandmarks.length; i++) {

      final Landmark previousLandmark = correctedLandmarks.firstWhereOrNull
        ((cL) => correctedLandmarks[i].prevIndex == cL.currentIndex)
        ?.landmark ?? landmarks[correctedLandmarks[i].prevIndex];

      lines.add(ExerciseLineLandmark(
            width: width,
            height: height,
            x1: previousLandmark.x,
            y1: previousLandmark.y,
            x2: correctedLandmarks[i].landmark.x,
            y2: correctedLandmarks[i].landmark.y,
            color: AppStyles.correctionColor,
          ));

    }

    return lines.toList();
  }

  List<Widget> generateHandCircleWidgets(List<Landmark> landmarks, height, width,
      frameDimensions) {

    if(landmarks.length < 33) return [];

    final uiLandmarks = getUiLandmarks(landmarks ,frameDimensions);

    return List.generate(ExerciseConsts.agilityPartsIndices.length, (i) =>
        ExerciseAgilityPartLandmark(
          landmark: uiLandmarks[ExerciseConsts.agilityPartsIndices[i]],
          sWidth: width, sHeight: height,
          key: Key(i.toString()),
        )
    );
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

