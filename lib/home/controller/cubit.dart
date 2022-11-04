// ignore_for_file: non_constant_identifier_names
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/home/controller/states.dart';

import '../../shared/constants/app_consts.dart';

class HomeCubit extends Cubit<HomeState> {

  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  String? name;

  // EVENTS
  void ButtonPress(context, key) {
    key.currentState!.setPage(AppConsts.navBarRoutes.indexOf("/workout"));
  }

  void GetUserLocalData() async {
    emit(HomeLocalDatabaseLoadingState());
    Box userBox= await Hive.openBox("user");
    name = userBox.get("name")?.split(" ")[0];
    print(userBox.get("name"));
    emit(HomeLocalDatabaseSuccessState());

  }
}