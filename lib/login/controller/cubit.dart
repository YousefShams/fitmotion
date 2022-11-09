import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/login/controller/states.dart';

class LoginCubit extends Cubit<LoginStates> {

  LoginCubit(): super(onPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;
  var formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  String? errorMessage;

  Future LoginSubmitEvent() async
  {
    if(formKey.currentState!.validate()) {
      emit(AuthLoadingState());
      try{
        UserCredential userCre =  await  FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password:passwordController.text
        );
        print(userCre.user?.email);
        errorMessage = null;
        emit(AuthSuccessState());
      }on FirebaseAuthException catch(error)
      {
        if(error.code == 'user-not-found')
        {
          errorMessage = "Not Found";
        }else if(error.code=='Wrong-password')
        {
          errorMessage = "Wrong Password";
        }
        emit(AuthErrorState());
      }
    }
  }

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(rememberMeButtonIsTrue_State()); //here
  }

}
