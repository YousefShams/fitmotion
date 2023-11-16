import 'package:onboarding/model/community_plan.dart';
import 'package:onboarding/model/monthly_plan.dart';

class CommunityMonthlyPlan implements CommunityPlan {


  @override
  int likes;
  @override
  final String userId;
  @override
  final MonthlyPlan plan;
  @override
  late String id;

  CommunityMonthlyPlan(this.plan, this.userId, this.likes){
    id = "$userId${plan.id}";
  }

  void addLike() {
    likes+=1;
  }

  factory CommunityMonthlyPlan.fromJson(Map<String,dynamic> json) {
    return CommunityMonthlyPlan(MonthlyPlan.fromJson(json["plan"]),
      json["userId"], json["likes"]);
  }

  @override
  Map<String,dynamic> toJson() {
    return {
      "plan" : plan.toJson(),
      "userId" : userId,
      "likes" : likes,
    };
  }

}