
class User {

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

  User({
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
      'imageUrl': imageUrl
    };

  }

  //Constructor that creates new user object from a Map that came from the db
  User.fromDatabase(json){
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
  }
}