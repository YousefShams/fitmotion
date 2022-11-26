import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/model/user_model.dart';

class UserRepository {

  final localApi = LocalApi();
  final remoteApi = RemoteApi();


  Future<UserModel> getCurrentUserFromLocal() async {
    Map userData = await localApi.getData();
    return UserModel.fromDatabase(userData);
  }

  Future<Map> getDataFromLocal() async {
    Map userData = await localApi.getData();
    return userData;
  }

  Future<UserModel> getCurrentUserFromRemote() async {
    final currentUserId = FirebaseAuth.instance.currentUser?.email;
    final userData = await remoteApi.getData(collectionId: "users", docId: "$currentUserId");
    return UserModel.fromDatabase(userData);
  }

  Future saveCurrentUserInLocal(json) async {
    json["isSignedIn"] = true;
    json["isOnBoard"] = false;
    await localApi.postData(json: json);
  }

  Future saveCurrentUserInRemote(json) async {
    try {
      await remoteApi.postData(collectionId: "users", docId: json["id"], json: json);
      if(json["type"] != "trainee") {
        await remoteApi.postData(collectionId: "coaches", docId: json["id"], json: json);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }

  Future updateCurrentUserInLocal({key,value}) async {
    await localApi.updateData(key: key, value: value);
  }

  Future updateCurrentUserInRemote({key,value}) async {

    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.email;
      await remoteApi.updateData(collectionId: "users", docId: currentUserId, key: key, value: value);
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