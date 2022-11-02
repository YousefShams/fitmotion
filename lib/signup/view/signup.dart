import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/constants/string_consts.dart';
import 'package:onboarding/signup/view/components/signup_compnents.dart';
import '../controller/cubit.dart';
import '../controller/states.dart';


class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: BlocConsumer<SignupCubit, SignupState>(
        listener: (context, state) {
          if(state is SignUpSuccessState) {
            Navigator.pushReplacementNamed(context, "/home");
          }
        },
        builder: (context, state) {
          var cubit = SignupCubit.get(context);
          if(state is! SignUpLoadingState && !cubit.isSignedUp) {
            return Scaffold(
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 30),
                          SignupLogo(screenSize),
                          SignupTitle(),
                          Form(
                              key: cubit.formKey,
                              child: Column(
                                children: [
                                  SignupTextField("full name", cubit),
                                  SignupTextField("email", cubit),
                                  SignupTextField("password", cubit),
                                  SignupTextField("phone", cubit),
                                  SignupTextField("city", cubit),
                                  SignupGenderRadio(
                                      cubit.gender, cubit.genderToggleEvent),
                                  SignupTypeRadio(
                                      cubit.type, cubit.typeToggleEvent),
                                  SignupAgeSlider(
                                      cubit.age, cubit.ageChangeEvent),
                                  SignupWeightSlider(
                                      cubit.weight, cubit.weightChangeEvent),
                                  SignupUploadImageRow(cubit),
                                  const SizedBox(height: 50),
                                  SignupButton(cubit.submitFormEvent),
                                  const SizedBox(height: 30),
                                  (cubit.signupErrorMessage == null) ?
                                  const SizedBox() :
                                  Text(
                                    "${cubit.signupErrorMessage}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.red,
                                    ),),
                                  const SizedBox(height: 20),
                                ],
                              )
                          ),
                        ],
                      ),
                    ),
                  ),
                )
            );
          }

          else {
            return AppComponents.LoadingScreen();
          }
        },
      ),
    );

  }

}