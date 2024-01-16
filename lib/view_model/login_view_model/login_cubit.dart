// ignore_for_file: non_constant_identifier_names
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../../repository/authentication_repository.dart';
import '../../repository/user_repository.dart';
import 'login_states.dart';


class LoginCubit extends Cubit<LoginStates> {

  final UserRepository _userRepo;
  LoginCubit(this._userRepo): super(OnPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;
  final formKey = GlobalKey<FormState>(); //here
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoaded = false;
  bool audioLoaded = false;

  Future downloadMusic() async {
    try {
      emit(AuthLoadingState());
      final hasAudio = await _userRepo.hasMusicFiles();
      if(!hasAudio) {
        final isConnected = await Utils.isConnected();
        if(isConnected) {
          Utils.showToastMessage("Preparing your plans, this may take a few minutes", isInfo: true);
          await _userRepo.downloadMusicFiles().timeout(const Duration(minutes: 4),
              onTimeout: (){ throw Exception("");});
          audioLoaded = true;
        }
        else {
          audioLoaded = false;
          throw Exception("");
        }
      }
      else {
        audioLoaded = true;
      }
    }
    catch(e) {
      audioLoaded = false;
      Utils.showToastMessage(AppStrings.connectionError);
      emit(AuthErrorState(AppStrings.connectionError));
    }
  }

  Future LoginSubmitEvent(context) async {
    final authRepo = AuthRepository();

    final isFormValid = formKey.currentState!.validate();

    await downloadMusic();

    if(isFormValid && audioLoaded) {
      emit(AuthLoadingState());

      authRepo.loginUser(email: emailController.text, password: passwordController.text).then((value) async {

        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainRoute, (_) => false);
        emit(AuthSuccessState());

      }).onError((error, _) {
        Utils.showToastMessage(error.toString());
        emit(AuthErrorState(error.toString()));
      });

    }
  }


  void OnAnimationLoaded() {
    isLoaded = true;
    emit(AnimationLoadedState());
  }

}
