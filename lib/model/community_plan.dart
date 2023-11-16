
import 'package:onboarding/model/plan.dart';

abstract class CommunityPlan {

  final String id;
  final String userId;
  final Plan plan;
  int likes;


  CommunityPlan(this.id, this.userId, this.likes, this.plan);



  Map<String,dynamic> toJson();

  static String getId(Plan plan, String userId) {
    return "$userId${plan.id}";
  }
}