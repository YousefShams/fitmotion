import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/model/plan.dart';
import 'package:onboarding/model/weight_data.dart';
import '../shared/enums/user_goals_enum.dart';
import 'monthly_plan.dart';


class UserModel {

  late String name;
  late String email;
  late String id;
  late String password;
  late String gender;
  String? imgUrl;
  late int height;
  late List<WeightData> weights;
  var progressionNum = 0;
  var level = 1;
  late double initialLevel;
  late double activityLevel;
  var secondsSpent = 0;
  var calories = 0;
  List<String> previousPosesNames=[];
  var totalScore = 0;
  var accuracy = 0;
  late UserGoal goal;
  List<MonthlyPlan> savedMonthlyPlans = [];
  List<DailyPlan> savedDailyPlans = [];

  int get weight => (weights.isEmpty) ? 0 : weights.last.weight;

  UserModel({
    required this.name,
    required this.email,
    required this.id,
    required this.password,
    required this.gender,
    required this.height,
    required this.weights,
    required this.imgUrl,
    required this.goal,
    required this.initialLevel,
    required this.activityLevel,
    this.progressionNum = 0,
    this.level = 1,
    this.secondsSpent = 0,
    this.previousPosesNames=const[],
    this.totalScore = 0,
    this.accuracy = 0,
    this.calories = 0,
    this.savedMonthlyPlans = const[],
    this.savedDailyPlans = const[],
  });


  Map<String, dynamic> toDatabase() {
    return {
      'name': name,
      'email': email,
      'id': id,
      'password': password,
      'gender': gender,
      'imgUrl': imgUrl,
      'height': height,
      'weights': weights.map((e) => e.toJson()).toList(),
      "totalScore" : totalScore,
      "accuracy" : accuracy,
      "calories" : calories,
      "level" : level,
      "secondsSpent" : secondsSpent,
      "previousPoses" : previousPosesNames,
      "goal" : goal.name,
      "savedMonthlyPlans" : savedMonthlyPlans.map((e) => e.toJson()).toList(),
      "savedDailyPlans" : savedDailyPlans.map((e) => e.toJson()).toList(),
      "initialLevel" : initialLevel,
      "activityLevel" : activityLevel,
    };
  }


  UserModel.fromDatabase(json){
    name = json["name"];
    email= json["email"];
    id = json["id"];
    password= json["password"];
    imgUrl = json["imgUrl"];
    gender= json["gender"];
    height = (json["height"] as num).toInt();
    weights = (json["weights"] as List).map((e) => WeightData.fromJson(
        Map<String,dynamic>.from(e))).toList();
    totalScore = json["totalScore"];
    accuracy = json["accuracy"];
    level = json["level"];
    secondsSpent = json["secondsSpent"];
    previousPosesNames = List<String>.from(json["previousPoses"]);
    goal = UserGoal.values.firstWhere((e) => e.name == json["goal"]);
    savedMonthlyPlans = (json['savedMonthlyPlans'] as List).map(
            (e) => MonthlyPlan.fromJson(Map<String,dynamic>.from(e))).toList();
    savedDailyPlans = (json['savedDailyPlans'] as List).map(
            (e) => DailyPlan.fromJson(Map<String,dynamic>.from(e))).toList();
    calories = json["calories"];
    initialLevel = json["initialLevel"];
    activityLevel = json["activityLevel"];
  }

  UserModel copyWith({required newProgressionNum, required List<String> newPreviousPoses,
    required newLevel, required newSecondsSpent, required newTotalScore,
    required newAccuracy, required newCalories, dailyPlans = const[] }) {

    return UserModel(
      name: name, email: email, id: id, password: password, height: height,
      gender: gender, weights: weights, imgUrl:  imgUrl, calories: newCalories,
      previousPosesNames: newPreviousPoses, progressionNum: newProgressionNum,
      level: newLevel, secondsSpent: newSecondsSpent, totalScore: newTotalScore,
      accuracy: newAccuracy, goal: goal, initialLevel: initialLevel,
      activityLevel:activityLevel
    );

  }


  void setDailyPlans(List<DailyPlan> plans) {
    savedDailyPlans = plans.toList();
  }

  void setMonthlyPlans(List<MonthlyPlan> plans) {
    savedMonthlyPlans = plans.toList();
  }

  void deletePlan(Plan plan) {
    savedDailyPlans.removeWhere((p) => p.id == plan.id);
    savedMonthlyPlans.removeWhere((p) => p.id == plan.id);
  }

  void addWeight(int weight) {
    final weightData = WeightData(weight, DateTime.now());
    weights.add(weightData);
  }
}
