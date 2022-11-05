import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/login/controller/states.dart';

class LoginCubit extends Cubit<LoginStates> {

  LoginCubit(): super(onPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;

  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(rememberMeButtonIsTrue_State()); //here
  }

}
