// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
import '../../shared/services/utils.dart';
import 'leaderboards_states.dart';

class LeaderboardsCubit extends Cubit<LeaderboardsState> {
  static LeaderboardsCubit get(context) => BlocProvider.of(context);

  List<UserModel> leaderboardsUsers = [];
  List<UserModel> allUsers = [];
  List<UserModel> viewUsers = [];
  UserModel? currentUser;
  late String userImgPath;
  final UserRepository userRepo;
  List<UserModel> top1000Users = [];
  List<UserModel> top100Users = [];
  late int currentButtonNumber =1;

  LeaderboardsCubit(this.userRepo) : super(LeaderboardsInitialState());

  Future<void> getAllUsers() async {
    emit(LeaderboardsLoadingState());
    try {
      currentUser = await userRepo.getCurrentUserFromLocal();
      userImgPath = Utils.getUserImagePath(currentUser?.imgUrl, currentUser!.gender);
      final users = await userRepo.getAllUsersFromRemote();

      // Sorting users according to their totalScore and saving to sortedUsers
      List<UserModel> sortedUsers = List.from(users);
      sortedUsers.sort((a, b) => b.totalScore.compareTo(a.totalScore));

      leaderboardsUsers = sortedUsers.toList();
      viewUsers = sortedUsers.toList();


      emit(LeaderboardsSuccessState());
    }

    catch (error) {
      debugPrint(error.toString());
      emit(LeaderboardsErrorState());
    }
  }


  Future<void> updateViewUsers(int buttonNumber) async {

    if (buttonNumber == 1) viewUsers = leaderboardsUsers.toList();


    else if (buttonNumber == 2) {
      if (leaderboardsUsers.length > 1000) viewUsers = leaderboardsUsers.sublist(0, 1000);


      else viewUsers = leaderboardsUsers;
    }

    else if (buttonNumber == 3) {
      if (leaderboardsUsers.length > 100) viewUsers = leaderboardsUsers.sublist(0, 100);

      else viewUsers = leaderboardsUsers;
    }

    currentButtonNumber = buttonNumber; // Assign new button number to currentButtonNumber
    emit(LeaderboardsSuccessState());
  }





}
