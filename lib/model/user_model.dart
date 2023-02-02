import 'package:onboarding/model/activity_model.dart';


class UserModel {

  late String name;
  late String email;
  late String id;
  late String password;
  late String phone;
  late String city;
  late String country;
  late String gender;
  late String type;
  String? imgUrl;
  late dynamic age;
  late dynamic weight;
  var progressionNum = 0;
  var level = 1;
  var secondsSpent = 0;
  List<Activity> previousPoses=[];
  var totalScore =0;
  var accuracy =-1;
  double lat = 0;
  double lng = 0;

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
    this.lat = 0,
    this.lng = 0,
    this.age,
    this.weight,
    this.imgUrl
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
      'imgUrl': imgUrl,
      'type': type,
      'age': age,
      'weight': weight,
      "lat": lat,
      "lng": lng,
      "totalScore" : totalScore,
      "accuracy" : accuracy,
      "level" : level,
      "secondsSpent" : secondsSpent,
      "previousPoses" : previousPoses.map((Activity pose) => {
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
    imgUrl = json["imgUrl"];
    country= json["country"];
    gender= json["gender"];
    type= json["type"];
    age= json["age"];
    weight= json["weight"];
    lat= double.parse(json["lat"].toString());
    lng= double.parse(json["lat"].toString());
    totalScore = json["totalScore"];
    accuracy = json["accuracy"];
    level = json["level"];
    secondsSpent = json["secondsSpent"];
    previousPoses = List<Activity>.from(json["previousPoses"].map((pose) => {
      Activity.fromDatabase(pose)
    }).toList());
  }

  void setAccuracy(newAccuracy) { accuracy = newAccuracy; }

  void setSecondsSpent (newSecondsSpent) { secondsSpent = newSecondsSpent; }

  void addPoseToPreviousPoses(Activity chosenPose) { previousPoses.add(chosenPose); }

  void addScore(int newScore) { totalScore += newScore; }

}
