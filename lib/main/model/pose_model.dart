
class Pose {

  late String name;
  late int difficulty;
  late String description;
  late String benefits;
  late String imagePath;


  Pose(this.name, this.difficulty, this.description, this.benefits,
      this.imagePath);

  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "benefits" : benefits,
      "imagePath": imagePath,
    };
  }

  Pose.fromDatabase(json) {
    name = json["name"];
    difficulty = json["difficulty"];
    description = json["description"];
    imagePath = json["imagePath"];
    benefits = json["benefits"];
  }

}