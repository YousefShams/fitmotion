// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/repository/coaches_repository.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import '../../data/local_api.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
import 'coaches_states.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  List<UserModel> coaches = [];

  List<UserModel> viewCoaches = [];

  String? coachesErrorMessage;

  bool isSearchedCoachesFound = true;

  bool isConnected = true;


  final coachesRepo = CoachesRepository(RemoteApi());
  final userRepo = UserRepository(LocalApi(), RemoteApi());

  //EVENTS
  Future GetCoachesData (context, {refresh = false}) async {
    var mainCubit = MainCubit.get(context);

    if(mainCubit.allCoaches.isEmpty && !refresh) {

      emit(CoachesLoadingState());
      //isConnected = await InternetConnectionChecker().hasConnection;

      if(isConnected) {
        try {
          final userData = await userRepo.getCurrentUserFromLocal();
          final unorderedCoaches = await coachesRepo.getAllCoaches(userData);
          viewCoaches = coaches = coachesRepo.formatCoaches(unorderedCoaches, userData);
          mainCubit.SetCoaches(coaches);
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

    else {
      coaches = List<UserModel>.from(mainCubit.allCoaches.toList());
      viewCoaches = coaches.toList();
    }

  }

  void searchChangeEvent(String searchText) {

    isSearchedCoachesFound = true;

    List<UserModel> searchedCoaches = coaches.where((coach) =>
        coach.name.toLowerCase().contains(searchText.toLowerCase())).toList();


    if (searchText.isNotEmpty && searchedCoaches.isEmpty) {
      isSearchedCoachesFound = false;
    }

    else if (searchText.isNotEmpty && searchedCoaches.isNotEmpty) {
      viewCoaches = searchedCoaches.toList();
    }

    else { viewCoaches = coaches.toList(); }

    emit(SearchChangeState());
  }

  // void animateCoachesList() {
  //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  //     int ms = 800;
  //     viewCoaches.clear();
  //     for (var coach in orderedCoaches) {
  //       viewCoaches.add(coach);
  //       animatedListKey.currentState?.insertItem(viewCoaches.length-1, duration: Duration(milliseconds: ms));
  //       ms+=100;
  //     }
  //   });
  // }

}


