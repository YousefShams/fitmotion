// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/login/controller/states.dart';
import 'package:onboarding/signup/model/user_model.dart';

class LoginCubit extends Cubit<LoginStates> {

  LoginCubit(): super(OnPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;
  var formKey = GlobalKey<FormState>(); //here
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  Future LoginSubmitEvent(context) async {
    if(formKey.currentState!.validate()) {
      emit(AuthLoadingState());
      String? errorMessage = await UserModel.loginUser(email: emailController.text, password: passwordController.text);

      if(errorMessage == null) {
        Navigator.pushReplacementNamed(context, "/main");
        emit(AuthSuccessState());
      }

      else {
        emit(AuthErrorState(errorMessage));
      }

    }
  }

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(RememberMeButtonIsTrueState()); //here
  }

}
