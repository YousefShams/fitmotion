import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/model/user_model.dart';
import '../shared/constants/database_keys.dart';

class UserRepository {

  final LocalApi localApi;
  final RemoteApi remoteApi;

  UserRepository(this.localApi, this.remoteApi);

  Future<Map> getAllRecordsFromLocal(dbName) async {
    final data = await localApi.getAllData(dbName);
    return data;
  }

  Future<Map> getRecordFromLocal(dbName, id) async {
    final data = await localApi.getData(databaseName: dbName, id: id);
    return data;
  }

  Future setDataInLocal({required dbName, required Map<String,dynamic> value}) async {
    await localApi.saveData(databaseName: dbName, value: value);
  }

  Future<UserModel> getCurrentUserFromLocal() async {
    Map userData = await localApi.getAllData(DatabaseKeys.userBoxKey);
    return UserModel.fromDatabase(userData);
  }

  Future<UserModel> getCurrentUserFromRemote() async {
    final userId = FirebaseAuth.instance.currentUser?.email;
    final userData = await remoteApi.getData(databaseName: DatabaseKeys.userBoxKey, id: "$userId");
    return UserModel.fromDatabase(userData);
  }

  Future saveCurrentUserInLocal(userJson) async {
    await localApi.saveData(databaseName:DatabaseKeys.userBoxKey,value:userJson);
  }

  Future saveCurrentUserInRemote(userJson) async {

    try {
      await remoteApi.saveData(databaseName: DatabaseKeys.userBoxKey, id: userJson[DatabaseKeys.idUserKey], value: userJson);
      if(userJson[DatabaseKeys.typeUserKey] != DatabaseKeys.remoteTraineeKey) {
        await remoteApi.saveData(databaseName: DatabaseKeys.remoteCoachesKey, id: userJson[DatabaseKeys.idUserKey], value: userJson);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }


  Future updateCurrentUserInRemote({required key,required value}) async {

    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.email;
      await remoteApi.updateData(databaseName: DatabaseKeys.userBoxKey,
          id: currentUserId, key: key, value: value);
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }

}