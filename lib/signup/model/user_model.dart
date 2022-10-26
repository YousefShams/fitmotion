
import 'package:onboarding/signup/model/pose_model.dart';

class UserModel {

  late String name;
  late String email;
  late String password;
  late String phone;
  late String city;
  late String gender;
  late String type;
  late double age;
  late double weight;
  late String imageUrl;
  int level = 1;
  int secondsSpent = 0;
  List<Pose> previousPoses=[];
  int totalScore =0;
  int accuracy =-1;

  UserModel({
        required this.name,
        required this.email,
        required this.password,
        required this.phone,
        required this.city,
        required this.gender,
        required this.type,
        required this.age,
        required this.weight,
        required this.imageUrl
      });

  //Method that transforms the User object to a Map, this is required before
  //sending data to db, because the db requires sending data to it as a Map
  Map toDatabase() {

    return {
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'city': city,
      'gender': gender,
      'type': type,
      'age': age,
      'weight': weight,
      'imageUrl': imageUrl,
      "totalScore" : totalScore,
      "accuracy" : accuracy,
      "level" : level,
      "secondsSpent" : secondsSpent,
      "previousPoses" : previousPoses.map((Pose pose) => {
        pose.toDatabase()
      }).toList()

    };

  }

  //Constructor that creates new user object from a Map that came from the db
  UserModel.fromDatabase(json){
     name = json["name"];
     email= json["email"];
     password= json["password"];
     phone= json["phone"];
     city= json["city"];
     gender= json["gender"];
     type= json["type"];
     age= json["age"];
     weight= json["weight"];
     imageUrl= json["imageUrl"];
     totalScore = json["totalScore"];
     accuracy = json["accuracy"];
     level = json["level"];
     secondsSpent = json["secondsSpent"];
     previousPoses = List<Pose>.from(json["previousPoses"].map((pose) => {
       Pose.fromDatabase(pose)
     }).toList());
  }


  //void calculateProgression() {}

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