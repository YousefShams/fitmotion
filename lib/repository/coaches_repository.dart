
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/shared/constants/app_strings.dart';

import '../model/user_model.dart';

class CoachesRepository {
  final RemoteApi remoteApi;
  CoachesRepository(this.remoteApi);

  Future<List<UserModel>> getAllCoaches(currentUserModel) async {

    try {
      List<Map<String,dynamic>> coachesJson = await remoteApi.getAllData(AppStrings.dbCoaches);
      List<UserModel> coachesUnordered = coachesJson.map((coach) => UserModel.fromDatabase(coach)).toList();
      return coachesUnordered;
    }

    on FirebaseException catch (error) {
      debugPrint(error.message);
      return [];
    }

  }

  List<UserModel> formatCoaches(coaches, currentUserModel) {
    List<UserModel> coachesOrdered = [];
    List<UserModel> foreignersCoaches =[];
    List<UserModel> countryCoaches =[];

    for (var coach in coaches) {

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


}