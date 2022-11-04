// ignore_for_file: non_constant_identifier_names
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/main/controller/states.dart';

import '../../shared/constants/app_consts.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitialState());

  static MainCubit get(context) => BlocProvider.of(context);

  // STATE VARIABLES
  int navBarIndex = 2; //Home
  final navBarKey = GlobalKey<CurvedNavigationBarState>();

  // EVENTS
  void ToggleNavBar(index, context) async {
    navBarIndex = index;
    emit(PageChangeState());
  }
}
