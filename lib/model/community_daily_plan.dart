import 'package:onboarding/model/daily_plan.dart';
import 'community_plan.dart';

class CommunityDailyPlan implements CommunityPlan {

  @override
  int likes;
  @override
  final String userId;
  @override
  final DailyPlan plan;
  @override
  late String id;

  CommunityDailyPlan(this.plan,this.userId, this.likes,) {
    id = "$userId${plan.id}";
  }

  void addLike() {
    likes+=1;
  }

  factory CommunityDailyPlan.fromJson(Map<String,dynamic> json) {
    return CommunityDailyPlan(DailyPlan.fromJson(json["plan"]), json["userId"],
        json["likes"]);
  }

  @override
  Map<String,dynamic> toJson() {
    return {
      "userId" : userId,
      "likes" : likes,
      "plan" : plan.toJson(),

    };
  }
}