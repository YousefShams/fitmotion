// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:onboarding/coaches/controller/states.dart';
import '../../signup/model/user_model.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  List<UserModel> coaches = [];

  List<UserModel> viewCoaches = [];

  String? coachesErrorMessage;

  bool isConnected = true;

  //EVENTS
  Future GetCoachesData () async {

    emit(CoachesLoadingState());
    //isConnected = await InternetConnectionChecker().hasConnection;


    if(isConnected) {
      try {
        Box userBox = await Hive.openBox("user");
        String userCountry = userBox.get("data")["country"].toLowerCase();
        String userCity = userBox.get("data")["city"].toLowerCase();

        final coachesCollection = await FirebaseFirestore.instance.collection("coaches").get();
        List<UserModel> foreignersCoaches =[];
        List<UserModel> countryCoaches =[];

        for (var coachDoc in coachesCollection.docs) {
          String coachCountry = coachDoc.data()["country"].toLowerCase();
          String coachCity = coachDoc.data()["city"].toLowerCase();

          if (coachCity == userCity) {
            coaches.add(UserModel.fromDatabase(coachDoc.data()));
          }

          else if (coachCountry == userCountry) {
            countryCoaches.add(UserModel.fromDatabase(coachDoc.data()));
          }

          else {
            foreignersCoaches.add(UserModel.fromDatabase(coachDoc.data()));
          }
        }

        coaches.addAll(countryCoaches);
        coaches.addAll(foreignersCoaches);
        debugPrint("${coaches.length}");
        viewCoaches = coaches.toList();
        coachesErrorMessage = null;
        emit(CoachesSuccessState());
      }

      on FirebaseFirestore catch(error) {
        coachesErrorMessage = error.toString();
        emit(CoachesErrorState());
      }
    }

    else {
      emit(NoInternetState());
    }

  }

  void searchChangeEvent(String text) {
    if (text == "") {
      viewCoaches = coaches.toList();
    }
    else {
      viewCoaches = coaches.where((coach) => coach.name.toLowerCase().contains(text.toLowerCase())).toList();
    }
    emit(SearchChangeState());
  }

}