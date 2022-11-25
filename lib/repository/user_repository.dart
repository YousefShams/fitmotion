import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/model/user_model.dart';

class UserRepository {

  final localApi = LocalApi();
  final remoteApi = RemoteApi();

  Future<UserModel> getCurrentUser() async {
    Map<String,dynamic>? localUserData = await localApi.getData();

    final currentUserId = FirebaseAuth.instance.currentUser?.email;
    print(currentUserId);
    final Map<String,dynamic>? userData;

    if(localUserData!["id"] != currentUserId ) {
      userData = await remoteApi.getData(collectionId: "users", docId: "$currentUserId");
      debugPrint("Remote user" + userData.toString());
      return UserModel.fromDatabase(userData);
    }

    else {
      userData = localUserData;
      debugPrint("Local user");
      return UserModel.fromDatabase(userData);
    }


  }

  Future saveCurrentUser(json) async {
    try {
      await localApi.postData(json: json);
      await localApi.updateData(key: "isSignedIn", value: true);
      await remoteApi.postData(collectionId: "users", docId: json["id"], json: json);
      if(json["type"] != "trainee") {
        await remoteApi.postData(collectionId: "coaches", docId: json["id"], json: json);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }

  Future updateCurrentUser({key,value}) async {
    try {
      await localApi.updateData(key: key, value: value);

      final userData = await localApi.getData();
      final userId = userData!["id"];
      final userType = userData["type"];
      await remoteApi.updateData(collectionId: "users", docId: userId, key: key, value: value);
      if(userType != "trainee") {
        await remoteApi.updateData(collectionId: "coaches", docId: userId, key: key, value: value);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }
  }

  Future<List<UserModel>> getAllCoaches(currentUserModel) async {

    try {
      List<Map<String,dynamic>> coachesJson = await remoteApi.getAllData("coaches");
      List<UserModel> coachesUnordered = coachesJson.map((coach) => UserModel.fromDatabase(coach)).toList();

      List<UserModel> coachesOrdered = [];
      List<UserModel> foreignersCoaches =[];
      List<UserModel> countryCoaches =[];

      for (var coach in coachesUnordered) {

        if (coach.city.toLowerCase() == currentUserModel.city.toLowerCase()) {
          coachesOrdered.add(coach);
        }

        else if (coach.country.toLowerCase() == currentUserModel.country.toLowerCase()) {
          countryCoaches.add(coach);
        }

        else {
          foreignersCoaches.add(coach);
        }
      }

      coachesOrdered.addAll(countryCoaches);
      coachesOrdered.addAll(foreignersCoaches);


      return coachesOrdered;
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
      return [];
    }

  }

}