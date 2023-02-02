class User
{
  final String imagePath;
  final String name;
  final String email;
  final String password;
const User({
   required this.imagePath,
   required this.name,
   required this.email,
   required this.password,
});

User copy({
  String? imagePath,
  String? name,
  String? email,
  String? password,
})=>
    User (
      imagePath:imagePath??this.imagePath,
      name:imagePath??this.name,
      email:imagePath??this.email,
      password:imagePath??this.password,


);
static User fromJson(Map<String, dynamic> json)=>User
  (
  imagePath: json['imagePath'],
  name: json['name'],
  email: json['email'],
  password: json['password'],

);
  Map<String, dynamic>tojson()=>{
  'imagePath':imagePath,
  'name':name,
  'email':email,
  'password':password,

};
}