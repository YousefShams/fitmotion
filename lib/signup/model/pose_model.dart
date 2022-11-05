
class Pose {

  late String name;
  late int difficulty;
  late String description;
  late String benefits;
  late String imageUrl;


  Pose(this.name, this.difficulty, this.description, this.benefits,
      this.imageUrl);

  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "benefits" : benefits,
      "imageUrl": imageUrl,
    };
  }

  Pose.fromDatabase(json) {
    name = json["name"];
    difficulty = json["difficulty"];
    description = json["description"];
    imageUrl = json["imageUrl"];
    benefits = json["benefits"];
  }

}