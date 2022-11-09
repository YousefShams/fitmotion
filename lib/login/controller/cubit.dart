import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/login/controller/states.dart';
import 'package:onboarding/login/model/user_model.dart';

class LoginCubit extends Cubit<LoginStates> {

  LoginCubit(): super(onPressedButton());
  static  LoginCubit get(context)=>BlocProvider.of(context);

  //Variables
  bool value=false;
  var formKey = GlobalKey<FormState>(); //here
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  String? errorMessage;

  Future LoginSubmitEvent(context) async
  {
    if(formKey.currentState!.validate()) { //here
      emit(AuthLoadingState());
      try{
        final userCredential = await  FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password:passwordController.text
        );

        //here
        Box user = await Hive.openBox("user");
        if(user.get("data") == null) {
          String? userId =  userCredential.user?.email;
          final userData = await FirebaseFirestore.instance.collection("users").doc(userId).get();
          user.put("data", userData.data());
          user.put("isSignedIn", true);
        }

        Navigator.pushReplacementNamed(context, "/main");

        errorMessage = null;
        emit(AuthSuccessState());
      }

      on FirebaseAuthException catch(error)
      {
        errorMessage = error.message;
        emit(AuthErrorState());
      }
    }
  }

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(rememberMeButtonIsTrue_State()); //here
  }

}
