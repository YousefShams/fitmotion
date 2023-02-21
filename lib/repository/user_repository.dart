import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/model/recommended_poses.dart';
import 'package:onboarding/model/user_model.dart';
import '../shared/constants/database_keys.dart';


class UserRepository {

  final LocalApi localApi;
  final RemoteApi remoteApi;

  UserRepository(this.localApi, this.remoteApi);

  Future<Map> getAllDataFromLocal(dbName) async {
    final data = await localApi.getAllData(dbName);
    return data;
  }

  Future<dynamic> getRecordFromLocal(dbName, id) async {
    final data = await localApi.getData(databaseName: dbName, id: id);
    return data;
  }

  Future saveDataInLocal({required dbName, required Map<String,dynamic> value}) async {
    await localApi.saveData(databaseName: dbName, value: value);
  }

  Future<UserModel?> getCurrentUserFromLocal() async {
    Map userData = await localApi.getAllData(DatabaseKeys.userBoxKey);
    if(userData.isEmpty) {
      return null;
    }
    return UserModel.fromDatabase(userData);
  }

  Future<UserModel> getCurrentUserFromRemote() async {
    final userId = FirebaseAuth.instance.currentUser?.email;
    final userData = await remoteApi.getData(databaseName: DatabaseKeys.userBoxKey, id: "$userId");
    return UserModel.fromDatabase(userData);
  }

  Future saveCurrentUserInLocal(Map<String,dynamic> userJson) async {
    await localApi.saveData(databaseName:DatabaseKeys.userBoxKey, value:userJson);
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
  
  Future saveRecommendedPosesInLocal(List<String> posesNames) async {

    DateTime date = DateTime.now();
    const dbName = DatabaseKeys.recommendedPosesBoxKey;

    final prevRecommendedJson = await localApi.getAllData(dbName);
    RecommendedPoses currRecommended = RecommendedPoses(posesNames, date.year, date.month, date.day);

    if(prevRecommendedJson.isEmpty) {
      await localApi.saveData(databaseName: dbName, value: currRecommended.toDatabase());
    }

    else {
      final prevRecommended = RecommendedPoses.fromDatabase(prevRecommendedJson);
      if(prevRecommended.poseNames.isEmpty) {
        await localApi.saveData(databaseName: dbName, value: currRecommended.toDatabase());
      }
    }


    // else {
    //   final RecommendedPoses prevRecommended = RecommendedPoses.fromDatabase(prevRecommendedJson);
    //   if(editMode) date = prevRecommended.getDate();
    //   currRecommended = RecommendedPoses(posesNames, date.year, date.month, date.day);
    //   //final isSameDay = recommendedPoses.getDate().difference(prevRecommended.getDate()).inDays==0;
    //   if(prevRecommended.poseNames.isEmpty && !editMode /*&& !isSameDay*/ || prevRecommended.poseNames.isNotEmpty && editMode ) {
    //     await localApi.saveData(databaseName: dbName, value: currRecommended.toDatabase());
    //   }
    // }
  }

  Future updateCurrentUserInRemote({required key,required value}) async {

    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.email;
      await remoteApi.updateData(databaseName: DatabaseKeys.userBoxKey,
          id: currentUserId, key: key, value: value);
      final user = await getCurrentUserFromLocal();

      if(user!.type != DatabaseKeys.remoteTraineeKey) {
        await remoteApi.updateData(databaseName: DatabaseKeys.remoteCoachesKey,
            id: currentUserId, key: key, value: value);
      }
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
    }

  }
}