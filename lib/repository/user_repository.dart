import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/shared/constants/app_strings.dart';

class UserRepository {

  final LocalApi localApi;
  final RemoteApi remoteApi;

  UserRepository(this.localApi, this.remoteApi);

  Future<Map> getDataFromLocal() async {
    Map userData = await localApi.getData();
    return userData;
  }

  Future setDataInLocal({key,value}) async {
    await localApi.saveData(key: key, value: value);
  }

  Future<UserModel> getCurrentUserFromLocal() async {
    Map userData = await localApi.getData();
    return UserModel.fromDatabase(userData);
  }

  Future<UserModel> getCurrentUserFromRemote() async {
    final currentUserId = FirebaseAuth.instance.currentUser?.email;
    final userData = await remoteApi.getData(collectionId: AppStrings.dbUsers, docId: "$currentUserId");
    return UserModel.fromDatabase(userData);
  }

  Future saveCurrentUserInLocal(json) async {
    json[AppStrings.dbIsSignedIn] = true;
    json[AppStrings.dbIsOnBoard] = false;
    await localApi.saveAllData(json: json);
  }

  Future saveCurrentUserInRemote(json) async {

    try {
      await remoteApi.saveAllData(collectionId: AppStrings.dbUsers, docId: json[AppStrings.dbId], json: json);
      if(json[AppStrings.dbType] != AppStrings.dbTrainee) {
        await remoteApi.saveAllData(collectionId: AppStrings.dbCoaches, docId: json[AppStrings.dbId], json: json);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }

  Future updateCurrentUserInLocal({key,value}) async {
    await localApi.saveData(key: key, value: value);
  }

  Future updateCurrentUserInRemote({key,value}) async {

    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.email;
      await remoteApi.saveData(collectionId: AppStrings.dbUsers,
          docId: currentUserId, key: key, value: value);
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }

}