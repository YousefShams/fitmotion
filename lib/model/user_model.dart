import 'package:onboarding/model/yoga_activity_model.dart';

import '../data/exercises/poses_data.dart';
import '../shared/enums/user_goals_enum.dart';


class UserModel {

  late String name;
  late String email;
  late String id;
  late String password;
  late String gender;
  String? imgUrl;
  late int age;
  late int weight;
  var progressionNum = 0;
  var level = 1;
  var secondsSpent = 0;
  List<String> previousPosesNames=[];
  var totalScore =0;
  var accuracy = 0;
  late UserGoal goal;

  UserModel({
    required this.name,
    required this.email,
    required this.id,
    required this.password,
    required this.gender,
    required this.age,
    required this.weight,
    required this.imgUrl,
    required this.goal,
    this.progressionNum = 0,
    this.level = 1,
    this.secondsSpent = 0,
    this.previousPosesNames=const[],
    this.totalScore = 0,
    this.accuracy = 0,
  });

  Map<String, dynamic> toDatabase() {

    return {
      'name': name,
      'email': email,
      'id': id,
      'password': password,
      'gender': gender,
      'imgUrl': imgUrl,
      'age': age,
      'weight': weight,
      "totalScore" : totalScore,
      "accuracy" : accuracy,
      "level" : level,
      "secondsSpent" : secondsSpent,
      "previousPoses" : previousPosesNames,
      "goal" : goal.name
    };

  }

  UserModel.fromDatabase(json){
    name = json["name"];
    email= json["email"];
    id = json["id"];
    password= json["password"];
    imgUrl = json["imgUrl"];
    gender= json["gender"];
    age= (json["age"] as num).toInt();
    weight= (json["weight"] as num).toInt();
    totalScore = json["totalScore"];
    accuracy = json["accuracy"];
    level = json["level"];
    secondsSpent = json["secondsSpent"];
    previousPosesNames = List<String>.from(json["previousPoses"]);
    goal = UserGoal.values.firstWhere((e) => e.name == json["goal"]);
  }

  UserModel copyWith({required newProgressionNum, required List<String> newPreviousPoses,
    required newLevel, required newSecondsSpent, required newTotalScore, required newAccuracy
  }) {
    return UserModel(
      name: name, email: email, id: id, password: password, age: age,
      gender: gender, weight: weight, imgUrl:  imgUrl,
      previousPosesNames: newPreviousPoses, progressionNum: newProgressionNum,
      level: newLevel, secondsSpent: newSecondsSpent, totalScore: newTotalScore,
      accuracy: newAccuracy, goal: goal
    );
  }

  List<YogaActivity> getPreviousPoses() {
    List<YogaActivity> poses = [];
    for(String prevPoseName in previousPosesNames) {
      for (var poseJson in YogaExercisesData) {
        final pose = YogaActivity.fromDatabase(poseJson);
        if(prevPoseName == pose.name) poses.add(pose);
      }
    }
    return poses;
  }

}
