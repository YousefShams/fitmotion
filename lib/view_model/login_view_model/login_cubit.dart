// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local_api.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/shared/services/utils.dart';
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
        await getUserData();
        Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
        emit(AuthSuccessState());
      }

      else {
        emit(AuthErrorState(errorMessage));
      }

    }
  }

  Future getUserData() async {
    final userRepo = UserRepository(LocalApi(), RemoteApi());

    try {
      final userData = await userRepo.getCurrentUserFromLocal();
      if(userData == null) {
        final user = await userRepo.getCurrentUserFromRemote().timeout(const Duration(seconds:10), onTimeout: (){throw Exception();});
        await userRepo.saveCurrentUserInLocal(user.toDatabase());
      }
    }

    catch(error) {
      Utils.showToastMessage("check your internet connection");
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
