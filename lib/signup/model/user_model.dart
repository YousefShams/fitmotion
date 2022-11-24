import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/signup/model/pose_model.dart';

import '../../shared/constants/poses_data.dart';

class UserModel {

  late String name;
  late String email;
  late String id;
  late String password;
  late String phone;
  late String city;
  late String country;
  late String countryCode;
  late String gender;
  late String type;
  late dynamic age;
  late dynamic weight;
  var progressionNum = 0;
  var level = 1;
  var secondsSpent = 0;
  List<Pose> previousPoses=[];
  var totalScore =0;
  var accuracy =-1;

  UserModel({
    required this.name,
    required this.email,
    required this.id,
    required this.password,
    required this.phone,
    required this.city,
    required this.country,
    required this.gender,
    required this.type,
    this.age,
    this.weight,
  });


  Map<String, dynamic> toDatabase() {

    return {
      'name': name,
      'email': email,
      'id': id,
      'password': password,
      'phone': phone,
      'city': city,
      'country' : country,
      'gender': gender,
      'type': type,
      'age': age,
      'weight': weight,
      "totalScore" : totalScore,
      "accuracy" : accuracy,
      "level" : level,
      "secondsSpent" : secondsSpent,
      "previousPoses" : previousPoses.map((Pose pose) => {
        pose.toDatabase()
      }).toList()

    };

  }

  UserModel.fromDatabase(json){
    name = json["name"];
    email= json["email"];
    id = json["id"];
    password= json["password"];
    phone= json["phone"];
    city= json["city"];
    country= json["country"];
    gender= json["gender"];
    type= json["type"];
    age= json["age"];
    weight= json["weight"];
    totalScore = json["totalScore"];
    accuracy = json["accuracy"];
    level = json["level"];
    secondsSpent = json["secondsSpent"];
    previousPoses = List<Pose>.from(json["previousPoses"].map((pose) => {
      Pose.fromDatabase(pose)
    }).toList());
  }



  Future<String?> signUpUser() async {

    Map<String, dynamic> user = toDatabase();

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if(user["type"] != "trainee") {
        await FirebaseFirestore.instance.collection("coaches").doc(user["id"]).set(user);
      }

      await FirebaseFirestore.instance.collection("users").doc(user["id"]).set(user);


      //String? currUserEmail = FirebaseAuth.instance.currentUser?.email;

      Box userBox = await Hive.openBox("user");
      await userBox.put("isSignedIn", true);
      await userBox.put("data", user);

      return null;
    }

    on FirebaseException catch(error) {
      return error.message.toString();
    }
  }

  static Future<String?> loginUser({email, password}) async {

    try {

      final userCredential = await  FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password
      );

      Box user = await Hive.openBox("user");
      String? userId =  userCredential.user?.email;
      final userData = await FirebaseFirestore.instance.collection("users").doc(userId).get();
      user.put("data", userData.data());
      user.put("isSignedIn", true);
      return null;
    }

    on FirebaseAuthException catch (error) {
      return "${error.message}";
    }

  }


  List<Pose> calculateProgression() {

    //Checking current level
    int numOfCurrUserLevelPoses = 0;
    int numOfCurrLevelPoses = 0;

    List<String> prevPoseNames = [];
    List<Pose> currLevelPosesNotPerformed = [];

    for (Pose prevPose in previousPoses) {

      bool isContainName = prevPoseNames.contains(prevPose.name);

      if (prevPose.difficulty == level && !isContainName ) {
        numOfCurrUserLevelPoses++;
      }

      prevPoseNames.add(prevPose.name);
    }

    for (Map pose in YogaPoses) {
      if (pose["difficulty"] == level) {
        numOfCurrLevelPoses++;

        if( !(prevPoseNames.contains(pose["name"])) ) {
          currLevelPosesNotPerformed.add(Pose.fromDatabase(pose));
        }
      }

    }

    if (numOfCurrLevelPoses == numOfCurrUserLevelPoses) {
      level = level + 1;

      for (Map pose in YogaPoses) {
        if (pose["difficulty"] == level) {
          currLevelPosesNotPerformed.add(Pose.fromDatabase(pose));
        }
      }
    }


    //Calculate Progression Number
    int progressionNum = 1;

    for (var pose in previousPoses) {
      progressionNum += pose.difficulty;
    }

    //Calculate Recommended Poses
    num temp = progressionNum;
    List<Pose> recommendedPoses = [];
    var random = Random();
    int randomIndex = random.nextInt(currLevelPosesNotPerformed.length);
    recommendedPoses.add(currLevelPosesNotPerformed[randomIndex]);

    //currLevelPosesNotPerformed.remove(recommendedPoses[0]);
    temp-= level;

    while(temp>0) {
      int randomIndex = random.nextInt(YogaPoses.length);
      if (YogaPoses[randomIndex]["difficulty"] <= level) {
        recommendedPoses.add(Pose.fromDatabase(YogaPoses[randomIndex]));
        temp-= YogaPoses[randomIndex]["difficulty"];
      }
    }

    return recommendedPoses;
  }


  void addPoseToPreviousPoses(Pose chosenPose) {
    previousPoses.add(chosenPose);
  }


  void addScore(int newScore) {
    totalScore += newScore;
  }


  void calculateAccuracy (List<bool> detections) {
    int numOfRightPoses =0;

    for(bool detection in detections) {
      if (detection == true) numOfRightPoses++;
    }

    double newPoseAccuracy = numOfRightPoses / detections.length;
    double newAccuracy;

    if (accuracy == -1) {
      newAccuracy = newPoseAccuracy;
      accuracy = newAccuracy.toInt();
    }

    else {
      newAccuracy = (accuracy* previousPoses.length + newPoseAccuracy.toInt()) / previousPoses.length+1;
      accuracy = newAccuracy.toInt();
    }
  }


  void calculateSecondsSpent() {
    secondsSpent = 20 * previousPoses.length;
  }
}
