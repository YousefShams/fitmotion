import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
import 'leaderboards_states.dart';

class LeaderboardsCubit extends Cubit<LeaderboardsState> {
  static LeaderboardsCubit get(context) => BlocProvider.of(context);

  List<UserModel> leaderboardUsers = [];
  List<UserModel> allUsers = [];
  List<UserModel> viewUsers = [];
  UserModel? currentUser;
  late String userImgPath;
  final UserRepository userRepo;

  LeaderboardsCubit( this.userRepo) : super(LeaderboardsInitialState());

  Future<void> getAllUsers() async {
    emit(LeaderboardsLoadingState());
    try {
      currentUser = await userRepo.getCurrentUserFromLocal();
      userImgPath = getUserImagePath(currentUser?.imgUrl, currentUser!.gender);
      final users = await userRepo.getAllUsersFromRemote();

      //start
      List<UserModel> sortedUsers = List.from(users);
      sortedUsers.sort((a,b)=> b.totalScore.compareTo(a.totalScore));
      leaderboardUsers = sortedUsers.toList();
      viewUsers = sortedUsers.toList();
      //end

      emit(LeaderboardsSuccessState());
    }

    catch (error) {
      debugPrint(error.toString());
      emit(LeaderboardsErrorState());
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
