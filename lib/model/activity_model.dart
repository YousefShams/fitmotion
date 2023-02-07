import 'angle_model.dart';

class Activity {

  final String name;
  final int difficulty;
  final String description;
  final String benefits;
  final String imageUrl;
  final Map<int, Angle> angles;
  //final Map<int, Angle> hAngles;




  Activity(this.name, this.difficulty, this.description, this.benefits, this.imageUrl, this.angles, /*this.hAngles*/);

  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "benefits" : benefits,
      "imageUrl": imageUrl,
      "angles": angles,
      //"hAngles": hAngles
    };
  }

  factory Activity.fromDatabase(json) {
    return Activity(json["name"], json["difficulty"], json["description"],
        json["benefits"], json["imageUrl"], json["angles"], /*json["hAngles"]*/);
  }

}