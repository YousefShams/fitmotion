import '../shared/constants/poses_data.dart';
import 'activity_model.dart';

class RecommendedPoses {

  final List<String> poseNames;
  final int year;
  final int month;
  final int day;

  RecommendedPoses(this.poseNames, this.year, this.month, this.day);


  Map<String, dynamic> toDatabase() {
    return {
      "poseNames": poseNames,
      "year" : year,
      "month": month,
      "day": day
    };
  }

  factory RecommendedPoses.fromDatabase(json) {
    return RecommendedPoses(
        json["poseNames"],
        json["year"],
        json["month"],
        json["day"]
    );
  }

  DateTime getDate() {
   return DateTime(year,month,day);
  }

  List<Activity> getPoses() {
    final allPoses = List<Activity>.from(YogaPoses.map((pose) => Activity.fromDatabase(pose)).toList());
    List<Activity> recommendedPoses = [];
    for (var poseName in poseNames) {
      for (var pose in allPoses) {
        if(poseName == pose.name) recommendedPoses.add(pose);
      }
    }
    return recommendedPoses;
  }

}