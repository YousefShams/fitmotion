import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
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

  LeaderboardsCubit( this.userRepo) : super(LeaderboardsInitialState());

  Future<void> getAllUsers() async {
    emit(LeaderboardsLoadingState());
    try {
      currentUser = await userRepo.getCurrentUserFromLocal();
      userImgPath = getUserImagePath(currentUser?.imgUrl, currentUser!.gender);
      final users = await userRepo.getAllUsersFromRemote();

      // Sorting users according to their totalScore and saving to sortedUsers
      List<UserModel> sortedUsers = List.from(users);
      sortedUsers.sort((a, b) => b.totalScore.compareTo(a.totalScore));

      leaderboardsUsers = sortedUsers.toList();
      viewUsers = sortedUsers.toList();

      // Update the top users lists
      onAllPressed();
      getTop1000Users();
      getTop100Users();

      emit(LeaderboardsSuccessState());
    } catch (error) {
      debugPrint(error.toString());
      emit(LeaderboardsErrorState());
    }
  }

  void onAllPressed(){
    List<UserModel> sortedUsers = List.from(leaderboardsUsers);
    sortedUsers.sort((a, b) => b.totalScore.compareTo(a.totalScore));
    allUsers = sortedUsers.toList();
  }

  void getTop1000Users() {
    if (viewUsers.length > 1000) {
      top1000Users = viewUsers.sublist(0, 1000);
    } else {
      top1000Users = viewUsers;
    }
  }

  void getTop100Users() {
    if (viewUsers.length > 100) {
      top100Users = viewUsers.sublist(0, 100);
    } else {
      top100Users = viewUsers;
    }
  }

  Future<void> updateViewUsers(int buttonNumber) async {
    if (buttonNumber == 1) {
      viewUsers = allUsers;
    } else if (buttonNumber == 2) {
      if (leaderboardsUsers.length > 1000) {
        viewUsers = leaderboardsUsers.sublist(0, 1000);
      } else {
        viewUsers = leaderboardsUsers;
      }
    } else if (buttonNumber == 3) {
      if (leaderboardsUsers.length > 100) {
        viewUsers = leaderboardsUsers.sublist(0, 100);
      } else {
        viewUsers = leaderboardsUsers;
      }
    }

    emit(LeaderboardsSuccessState());

  }


  Color getButtonColor(bool isPressed) {
    if (isPressed) {
      return Color(0xFF00FF92);
    } else {
      return Color(0xFFDBEDE7);
    }
  }

  Color getTextColor(bool isPressed) {
    if (isPressed) {
      return Color(0xFFFFFFFF);
    } else {
      return Color(0xFF485D68);
    }
  }

  String getUserImagePath(String? imgPath, String gender) {
    const imagesPath = "assets/images/";

    if(imgPath==null) {
      if(gender.toLowerCase() == "male") {
        return "${imagesPath}male-large.jpg";
      }
      else {
        return "${imagesPath}female-large.jpg";
      }
    }

    else {
      return imgPath;
    }
  }
}
