// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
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
  late int currentButtonNumber = 1;

  DocumentSnapshot? lastSnapshot;
  ScrollController scrollController = ScrollController();


  LeaderboardsCubit(this.userRepo) : super(LeaderboardsLoadingState());

  void getCurrentUserData() {
    try {
      currentUser = userRepo.getCurrentUserFromLocal();
      userImgPath = Utils.getUserImagePath(currentUser?.imgUrl, currentUser!.gender);
    }
    catch(e) {
      Utils.showToastMessage("Error while fetching data");
    }
  }

  Future<void> getNextTop10Users(BuildContext context) async {

    if(allUsers.isEmpty) emit(LeaderboardsLoadingState());
    else emit(LeaderboardsListLoadingState());

    try {

      final usersDocs = await userRepo.getTopLeaderboardUsersFromRemote(10, lastSnapshot);
      lastSnapshot = usersDocs.isNotEmpty ? usersDocs.last : lastSnapshot;
      final tenUsers = List<UserModel>.from(usersDocs.map((e) => UserModel.fromDatabase(e.data())));

      allUsers.addAll(tenUsers);


      // Sorting users according to their totalScore and saving to sortedUsers
      List<UserModel> sortedUsers = List.from(allUsers);
      sortedUsers.sort((a, b) => b.totalScore.compareTo(a.totalScore));

      leaderboardsUsers = sortedUsers.toList();
      viewUsers = sortedUsers.toList();


      if(context.mounted) emit(LeaderboardsSuccessState());
    }

    catch (error) {
      Utils.showToastMessage(AppStrings.connectionError);
      if(context.mounted) emit(LeaderboardsErrorState());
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

  void initListener(BuildContext context) {
    scrollController.addListener(() { onScrollEnd(context); });
  }

  Future onScrollEnd(BuildContext context) async {
    if (scrollController.offset >= scrollController.position.maxScrollExtent && !scrollController.position.outOfRange) {
      await getNextTop10Users(context);
      Future.delayed(const Duration(seconds: 1), (){
        if(scrollController.hasClients) {
          scrollController.animateTo(scrollController.position.maxScrollExtent-0.01,
              duration: const Duration(seconds: 1), curve: Curves.easeInOut);
        }
      });
    }
  }

  @override
  Future<void> close() async {
    scrollController.dispose();
    return super.close();
  }

}
