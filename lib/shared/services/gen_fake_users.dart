// import 'dart:math';
//
// import 'package:cloud_firestore/cloud_firestore.dart';
//
//
// List<Map<String, dynamic>> generateFakeUsers(int numOfFakeUsers, [int maxNumOfPreviousExcercises = 25]) {
//
//   String generate_random_string(int num_words, int word_length) {
//     var letters = 'abcdefghijklmnopqrstuvwxyz';
//     var words = <String>[];
//     for (var i = 0; i < num_words; i++) {
//       var word = List.generate(word_length, (index) => letters[Random().nextInt(letters.length)]).join();
//       words.add(word);
//     }
//     return words.join(' ');
//   }
//
//   var exercises = <Map<String, dynamic>>[{"name": "Push-ups", "difficulty": 2}, {"name": "Right High Stepping", "difficulty": 1}, {"name": "Left High Stepping", "difficulty": 1}, {"name": "Left Leg Kickback", "difficulty": 1}, {"name": "Right Leg Kickback", "difficulty": 1}, {"name": "Leg Exercise", "difficulty": 2}, {"name": "Bridge", "difficulty": 2}, {"name": "Abs Crunches", "difficulty": 2}, {"name": "Right Lunges", "difficulty": 2}, {"name": "Left Lunges", "difficulty": 2}, {"name": "Upward Dog", "difficulty": 2}, {"name": "Squats", "difficulty": 2}, {"name": "Boat", "difficulty": 2}, {"name": "Chair", "difficulty": 1}, {"name": "Cobra", "difficulty": 2}, {"name": "Downdog", "difficulty": 1}, {"name": "Goddess", "difficulty": 1}, {"name": "Half Moon", "difficulty": 2}, {"name": "Mountain", "difficulty": 1}, {"name": "Plank", "difficulty": 2}, {"name": "Revolved Triangle", "difficulty": 2}, {"name": "Side Plank", "difficulty": 2}, {"name": "Tree", "difficulty": 2}, {"name": "Warrior II", "difficulty": 2}, {"name": "Warrior III", "difficulty": 3}];
// //   var data = jsonDecode(File('exercises.json').readAsStringSync());
// //   for (var element in data) {
// //     exercises.add(element);
// //   }
//
//   var fakeUsers = <Map<String, dynamic>>[];
//   var gender = ['male', 'female'];
//   var types = ['trainee', 'fitness coach', 'yoga coach'];
//   bool levelRestricted = false;
//   final weightRanges = [ [2.3, 13.6], [13.6, 36.3], [36.3, 68], [45, 100] ];
//
//   for (var i = 0; i < numOfFakeUsers; i++) {
//     levelRestricted = (i >= (numOfFakeUsers*0.75).toInt());
//
//     var user = <String, dynamic>{};
//     var randomExercises = List.generate(Random().nextInt(maxNumOfPreviousExcercises) + 1, (index) => exercises[Random().nextInt(exercises.length)]);
//
//     user['age'] = Random().nextInt(61) + 15;
//     final int age = user['age'];
//     final rangeIndex = min(age ~/ 9, 3);
//     user['weight'] = double.parse((Random().nextDouble() * (weightRanges[rangeIndex][1] - weightRanges[rangeIndex][0]) + weightRanges[rangeIndex][0]).toStringAsFixed(2));
//
//     user['name'] = generate_random_string(2, 6);
//     user['city'] = generate_random_string(1, 8);
//     user['country'] = generate_random_string(1, 8);
//     user['email'] = '${generate_random_string(1, 8)}@${generate_random_string(1, 5)}.com';
//     user['id'] =  user['email'];
//     user['imgUrl'] = 'https://${generate_random_string(1, 8)}.com/${generate_random_string(1, 8)}.jpeg';
//
//     user['gender'] = gender[Random().nextInt(gender.length)];
//     user['password'] = '${generate_random_string(1, 8)}${Random().nextInt(900) + 100}';
//     user['phone'] =
//     '+${Random().nextInt(1000)}${Random().nextInt(900) + 100}${Random().nextInt(900) + 100}${Random().nextInt(900) + 100}';
//
//     user['previousPoses'] = (!levelRestricted) ? randomExercises.map((e) => e['name']).toList()
//         : exercises.map((e){ if(e['difficulty']==1 && Random().nextBool())  return e['name'];}).toList();
//     user['previousPoses'].removeWhere((pose) => pose==null);
//     user['previousPoses'] = user['previousPoses'].map((name) => {"name":name, "accuracy":Random().nextInt(101)}).toList();
//
//     user['accuracy'] = 0;
//     user['previousPoses'].forEach((e) { user['accuracy']+= e["accuracy"]; });
//     user['accuracy']/= user['previousPoses'].length;
//
//     user['secondsSpent'] = randomExercises.length * 30;
//     user['totalScore'] = randomExercises.length * Random().nextInt(51) + 30;
//     user['level'] = (levelRestricted) ? 1 :
//     randomExercises.reduce((value, element) => value['difficulty'].compareTo(element['difficulty']) > -1 ? value : element)['difficulty'];
//
//     user['type'] = types[Random().nextInt(types.length)];
//     user['lat'] = Random().nextDouble() * (90 - (-90)) + (-90);
//     user['lng'] = Random().nextDouble() * (180 - (-180)) + (-180);
//
//     fakeUsers.add(user);
//   }
//   fakeUsers.shuffle();
//   return fakeUsers;
// }
//
//
// Future generateAndSend500FakeUsers() async {
//
//
//   final users = generateFakeUsers(500);
//
// // Get a reference to the Firestore instance
//   final firestore = FirebaseFirestore.instance;
//
// // Create a batch write operation
//   final batch = firestore.batch();
//
// // Write each user to the batch
//   for (final user in users) {
//     final docRef = firestore.collection('fakeUsers').doc(user["id"]);
//     batch.set(docRef, user);
//   }
//
// // Commit the batch write operation
//   batch.commit().then((_) => print('Batch write successful'));
//
//
// }
//
//
// Future getFake() async {
//
//
// // Get a reference to the Firestore instance
//   final firestore = FirebaseFirestore.instance;
//
//   final docs = await firestore.collection('fakeUsers').get();
//   print("DOCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCS: ${docs.docs.length}");
// }