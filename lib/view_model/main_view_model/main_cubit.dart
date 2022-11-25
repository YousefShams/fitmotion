// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import '../../model/pose_model.dart';
import '../../model/user_model.dart';


class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);

  // STATE VARIABLES

  UserModel? userData;
  List<Pose> recommendedPoses = [];
  int navBarIndex = 2; //Home
  final navBarKey = GlobalKey<CurvedNavigationBarState>();

  // EVENTS
  void ToggleNavBar(index, context) {
    navBarIndex = index;
    emit(PageChangeState());
  }

  void GetUserLocalData() async {
    emit(DatabaseLoadingState());

    String? userId = FirebaseAuth.instance.currentUser?.email;
    Box userBox= await Hive.openBox("user");

    if(userBox.get("data") == null) {
      final user =await FirebaseFirestore.instance.collection("users").doc(userId).get();
      userBox.put("data", user.data());
    }

    userData = UserModel.fromDatabase(userBox.get("data"));
    recommendedPoses = userData!.calculateProgression();
    debugPrint(userData?.name);
    debugPrint("${recommendedPoses.length}");
    emit(DatabaseSuccessState());

  }

}
