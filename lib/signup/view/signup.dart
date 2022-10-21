import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = SignupCubit.get(context);
          return Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30),
                      SignupLogo(screenSize),
                      SignupTitle(),
                      Form(
                          child: Column(
                            children: [
                              SignupTextField("full name"),
                              SignupTextField("email"),
                              SignupTextField("password"),
                              SignupTextField("phone"),
                              SignupTextField("city"),
                              SignupGenderRadio(cubit.gender, cubit.genderToggleEvent),
                              SignupTypeRadio(cubit.type, cubit.typeToggleEvent),
                              SignupAgeSlider(cubit.age, cubit.ageChangeEvent),
                              SignupWeightSlider(cubit.weight, cubit.weightChangeEvent),
                              SignupUploadImageButton(),
                              const SizedBox(height: 35),
                              SignupButton(),
                              const SizedBox(height: 20),
                            ],
                          )
                      ),
                    ],
                  ),
                ),
              )
          );
        },
      ),
    );

  }

}