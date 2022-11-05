
class Pose {

  late String name;
  late int difficulty;
  late String description;
  late String imageUrl;
  late List landmarks;

  Pose(this.name, this.difficulty, this.description, this.imageUrl, this.landmarks);


  Map toDatabase () {
    return {
      "name":name,
      "difficulty": difficulty,
      "description": description,
      "imageUrl": imageUrl,
      "landmarks": landmarks
    };
  }

  Pose.fromDatabase(json) {
    name = json["name"];
    difficulty = json["difficulty"];
    description = json["description"];
    imageUrl = json["imageUrl"];
    landmarks = json["landmarks"];
  }

}