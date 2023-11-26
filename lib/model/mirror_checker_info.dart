import 'package:onboarding/model/angle_model.dart';
import 'package:onboarding/model/angle_result_model.dart';
import 'package:onboarding/model/landmark_model.dart';

class MirrorCheckerInfo {

  final List<MirrorCheckerItem> items = [];
  final int maxLength = 7;


  MirrorCheckerInfo();

  void addItem(bool? isCurrentUserSideRight, List<Landmark> landmarks,
      Map<int,Angle> angles, Map<int,AngleResult> angleResults) {

    if(items.length == maxLength) {
      items.clear();
    }
    items.add(MirrorCheckerItem(isCurrentUserSideRight ?? false, landmarks,
        angles, angleResults));
  }

  bool canMirror() => items.length == maxLength;

  List<bool> get isCurrentUserSideRightList => items.map((e) => e.isCurrentUserSideRight).toList();
  List<List<Landmark>> get landmarksLists => items.map((e) => e.landmarks).toList();
  List<Map<int,Angle>> get anglesLists => items.map((e) => e.angles).toList();
  List<Map<int,AngleResult>> get angleResultsLists => items.map((e) => e.angleResults).toList();

}


class MirrorCheckerItem {

  final bool isCurrentUserSideRight;
  final List<Landmark> landmarks;
  final Map<int,Angle> angles;
  final Map<int,AngleResult> angleResults;


  const MirrorCheckerItem(this.isCurrentUserSideRight, this.landmarks,
      this.angles, this.angleResults);


}