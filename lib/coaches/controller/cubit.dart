// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/coaches/controller/states.dart';
import '../../signup/model/user_model.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  List<UserModel> coaches = [];

  List<UserModel> viewCoaches = [];



  //EVENTS
  void GetCoachesData () async {
    emit(CoachesLoadingState());
    try {
      Box userBox = await Hive.openBox("user");
      String userCountry = userBox.get("data")["country"];

      final coachesCollection = await FirebaseFirestore.instance.collection("coaches").get();

      List<UserModel> foreignersCoaches =[];

      for (var coachDoc in coachesCollection.docs) {
        String coachCountry = coachDoc.data()["country"];
        if (coachCountry == userCountry) {
          coaches.add(UserModel.fromDatabase(coachDoc.data()));
        }
        else {
          foreignersCoaches.add(UserModel.fromDatabase(coachDoc.data()));
        }
      }
      coaches.addAll(foreignersCoaches);
      viewCoaches = coaches.toList();
      emit(CoachesSuccessState());
    }

    on FirebaseException catch(error) {
      emit(CoachesErrorState());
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