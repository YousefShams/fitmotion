import 'dart:math';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/mirror_checker_info.dart';
import 'package:onboarding/shared/constants/exercise_constants.dart';
import '../model/angle_model.dart';
import '../model/landmark_model.dart';
import 'calculator_repository.dart';

class MirrorCheckerRepository {

  Map<int,bool> lastMirrorResults = ExerciseConsts.angelNames.map((i,e) => MapEntry(i, false));

  Map<int,bool> shouldMirror(MirrorCheckerInfo mirrorChecker) {
    const threshold = 0.5;
    if(mirrorChecker.canMirror()) {
      for(var angleIndex in lastMirrorResults.keys) {
        final angelSideScore = _calculateAngleSideScore(angleIndex, mirrorChecker.isCurrentUserSideRightList);
        final bodyOrientationScore = _calculateBodyOrientationScore(mirrorChecker.landmarksLists);
        final angleSpikesScore = _calculateAngleSpikesScore(angleIndex, mirrorChecker.anglesLists);
        final angleDifferenceScore = _calculateAngleSimilarityScore(angleIndex, mirrorChecker.angleResultsLists);
        lastMirrorResults[angleIndex] = (angelSideScore + bodyOrientationScore +
            angleSpikesScore + angleDifferenceScore) >= threshold;
        // print("$angleIndex : ${angelSideScore + bodyOrientationScore +
        //     angleSpikesScore + angleDifferenceScore}");
      }
      return lastMirrorResults;
    }
    else {
      return lastMirrorResults;
    }
  }

  double _calculateAngleSideScore(int angleIndex, List<bool> isUserSideRightList) {
    final isRight = angleIndex % 2 == 0;
    double factor = 0;
    for(var isUserSideRight in isUserSideRightList) {
      final isSameSide = isRight == isUserSideRight;
      factor += isSameSide ? 0 : 0.2;
    }
    final score = (factor/isUserSideRightList.length) * 0.2;
    return score;
  }

  double _calculateBodyOrientationScore(List<List<Landmark>> landmarksLists) {
    double landmarksFactor = 0;
    int landmarksLength = landmarksLists.length;

    for(int listNum = 0; listNum < landmarksLists.length; listNum++) {
      final ratio = CalculatorRepository.calculateBodyOrientationRatio(landmarksLists[listNum]);
      if(ratio!=null) {
        landmarksFactor += 1-(ratio/0.53);
      } else {
        landmarksLength--;
      }
    }
    if(landmarksLength==0) return 0.3;
    final landmarksScore = (landmarksFactor/landmarksLength)*0.3;
    return landmarksScore;
  }

  double _calculateAngleSpikesScore(int angleIndex, List<Map<int, Angle>> anglesLists) {

    double spikesTotal = 0;
    double spikesLength = anglesLists.length-1;

    for(int listNum = 0; listNum < anglesLists.length-1; listNum++) {
      final angle1 = anglesLists[listNum][angleIndex]?.value;
      final angle2 = anglesLists[listNum+1][angleIndex]?.value;
      if(angle1!=null && angle2!=null) {
        spikesTotal+= CalculatorRepository.calculateAngleDifferences(angle1, angle2);
      } else {
        spikesLength-=1;
      }
    }
    if(spikesLength==0) return 0.3;
    final spikesAverage = min(spikesTotal/spikesLength, 25);
    final spikesScore = (spikesAverage/25) * 0.3;
    return spikesScore;
  }

  double _calculateAngleSimilarityScore(int angleIndex,
      List<Map<int, AngleResult>> angleResultsLists) {
    double accuracyDifference = 0;
    int accuraciesLength = angleResultsLists.length;
    final mirrorIndex = (angleIndex % 2 == 0) ? angleIndex-1 : angleIndex+1;
    for(int listNum = 0; listNum < angleResultsLists.length; listNum++) {
      final angle1 = angleResultsLists[listNum][angleIndex]?.accuracyPercentage;
      final angle2 = angleResultsLists[listNum][mirrorIndex]?.accuracyPercentage;

      if(angle1!=null && angle2!=null) {
        accuracyDifference += (angle1 - angle2).abs();
      } else {
        accuraciesLength--;
      }
    }
   
    if(accuraciesLength==0) return 0.2;
    final accuracyDiffAvg = min(accuracyDifference/accuraciesLength, 40);
    final accuracyDiffScore = (accuracyDiffAvg/40)*0.2;
    return accuracyDiffScore;
  }
}