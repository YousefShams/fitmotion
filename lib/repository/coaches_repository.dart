// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:onboarding/data/network/remote_api.dart';
// import '../model/user_model.dart';
// import '../shared/constants/database_keys.dart';
//
//
// class CoachesRepository {
//   final RemoteApi remoteApi;
//   CoachesRepository(this.remoteApi);
//
//   Future<List<UserModel>> getAllCoaches() async {
//
//     try {
//       List<Map<String,dynamic>> coachesJson = await remoteApi.getAllData(DBKeys.remoteCoachesKey);
//       List<UserModel> coachesUnordered = coachesJson.map((coach) => UserModel.fromDatabase(coach)).toList();
//       return coachesUnordered;
//     }
//
//     on FirebaseException {
//       rethrow;
//     }
//
//   }
//
//   List<UserModel> formatCoaches(coaches, currentUserModel) {
//     List<UserModel> coachesOrdered = [];
//     List<UserModel> foreignersCoaches =[];
//     List<UserModel> countryCoaches =[];
//
//     for (var coach in coaches) {
//
//       if (coach.city.toLowerCase() == currentUserModel.city.toLowerCase()) {
//         coachesOrdered.add(coach);
//       }
//
//       else if (coach.country.toLowerCase() == currentUserModel.country.toLowerCase()) {
//         countryCoaches.add(coach);
//       }
//
//       else {
//         foreignersCoaches.add(coach);
//       }
//     }
//
//     coachesOrdered.addAll(countryCoaches);
//     coachesOrdered.addAll(foreignersCoaches);
//
//     return coachesOrdered;
//
//   }
//
//
// }