import 'package:onboarding/model/yoga_activity_model.dart';
import 'package:onboarding/shared/constants/poses_data.dart';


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
  List<String> previousPosesNames=[];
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
    required this.age,
    required this.weight,
    required this.imgUrl,
    this.progressionNum = 0,
    this.level = 1,
    this.secondsSpent = 0,
    this.previousPosesNames=const[],
    this.totalScore = 0,
    this.accuracy = -1,
    this.lat = 0,
    this.lng = 0,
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
      "previousPoses" : previousPosesNames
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
    lat= json["lat"];
    lng= json["lng"];
    totalScore = json["totalScore"];
    accuracy = json["accuracy"];
    level = json["level"];
    secondsSpent = json["secondsSpent"];
    previousPosesNames = List<String>.from(json["previousPoses"]);
  }

  UserModel copyWith({required newProgressionNum, required List<String> newPreviousPoses,
    required newLevel, required newSecondsSpent, required newTotalScore, required newAccuracy
  }) {
    return UserModel(
      name: name, email: email, id: id, password: password, phone: phone, age: age,
      city: city, country: country, gender: gender, type: type, lat: lat, lng: lng,
      weight: weight, imgUrl:  imgUrl, previousPosesNames: newPreviousPoses, progressionNum: newProgressionNum,
      level: newLevel, secondsSpent: newSecondsSpent, totalScore: newTotalScore, accuracy: newAccuracy,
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
