// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../../model/user_model.dart';
import 'coaches_states.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  List<UserModel> coaches = [];

  List<UserModel> viewCoaches = [];

  String? coachesErrorMessage;

  bool isCoachesFound = true;

  bool isConnected = true;

  final userRepo = UserRepository();

  //EVENTS
  Future GetCoachesData () async {

    emit(CoachesLoadingState());
    //isConnected = await InternetConnectionChecker().hasConnection;


    if(isConnected) {
      try {
        final userData = await userRepo.getCurrentUserFromLocal();
        coaches = await userRepo.getAllCoaches(userData);
        viewCoaches = coaches.toList();
        coachesErrorMessage = null;
        emit(CoachesSuccessState());
      }

      on FirebaseException catch(error) {
        coachesErrorMessage = error.message;
        emit(CoachesErrorState());
      }
    }

    else {
      emit(NoInternetState());
    }

  }

  void searchChangeEvent(String text) {

    List<UserModel> searchedCoaches = coaches.where((coach) => coach.name.toLowerCase().contains(text.toLowerCase())).toList();
    isCoachesFound = true;

    if (text.isNotEmpty && searchedCoaches.isEmpty) {
      isCoachesFound = false;
    }
    else if (text.isNotEmpty && searchedCoaches.isNotEmpty) {
      viewCoaches = searchedCoaches.toList();
    }
    else {
      viewCoaches = coaches.toList();
    }

    emit(SearchChangeState());
  }

}

String capitalizeText(String text) {
  final String result;

  List<String> textArray = text.trim().split(" ").map((word) {
    return word.replaceRange(0, 1, word[0].toUpperCase());
  }).toList();

  result = textArray.join(" ");
  return result;
}
