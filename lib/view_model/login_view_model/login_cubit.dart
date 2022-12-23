// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import '../../repository/authentication_repository.dart';
import 'login_states.dart';


class LoginCubit extends Cubit<LoginStates> {

  LoginCubit(): super(OnPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;
  final formKey = GlobalKey<FormState>(); //here
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoaded = false;

  Future LoginSubmitEvent(context) async {
    final authRepo = AuthRepository();

    if(formKey.currentState!.validate()) {
      emit(AuthLoadingState());
      String? errorMessage = await authRepo.loginUser(email: emailController.text, password: passwordController.text);

      if(errorMessage == null) {
        Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
        emit(AuthSuccessState());
      }

      else { emit(AuthErrorState(errorMessage)); }

    }
  }

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(RememberMeButtonIsTrueState()); //here
  }

  void OnAnimationLoaded() {
    isLoaded = true;
    emit(AnimationLoadedState());
  }

}
