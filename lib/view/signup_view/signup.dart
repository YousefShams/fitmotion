import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/error_snackbar.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/view/signup_view/components/signup_wokplace_loaction_button.dart';
import '../../view_model/signup_view_model/signup_cubit.dart';
import '../../view_model/signup_view_model/signup_states.dart';
import 'components/signup_age_slider.dart';
import 'components/signup_button.dart';
import 'components/signup_country_picker.dart';
import 'components/signup_gender_radio.dart';
import 'components/signup_logo.dart';
import 'components/signup_map_screen.dart';
import 'components/signup_phone_field.dart';
import 'components/signup_text_field.dart';
import 'components/signup_title.dart';
import 'components/signup_type_radio.dart';
import 'components/signup_upload_row.dart';
import 'components/signup_weight_slider.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: BlocConsumer<SignupCubit, SignupState>(
        listener: (context, state) {
          if (state is SignUpSuccessState) {
            Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
          }
          else if (state is SignUpErrorState) {
            ShowErrorMessage(state.error);
          }
          else if (state is ValidationErrorState) {
            ShowErrorMessage("Please Enter Your Data Correctly");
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
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 10),
                          SignupLogo(screenSize),
                          const SignupTitle(),
                          Form(
                              key: cubit.formKey,
                              child: Column(
                                children: [
                                  SignupTextField("full name", cubit),
                                  SignupTextField("email", cubit),
                                  SignupTextField("password", cubit),
                                  SignupCountryPicker(context, cubit.country, cubit.updateCountry),
                                  SignupTextField("city", cubit),
                                  SignupPhoneField(cubit),
                                  SignupGenderRadio(cubit.gender, cubit.genderToggleEvent),
                                  SignupTypeRadio(cubit.type, cubit.typeToggleEvent),
                                  SignupAgeSlider(cubit.age, cubit.ageChangeEvent),
                                  SignupWeightSlider(cubit.weight, cubit.weightChangeEvent),
                                  SignupUploadImageRow(cubit),
                                  SignupLocationButton(location: cubit.location, userType: cubit.type, mainContext: context, changeViewEvent: cubit.changeViewEvent ,),
                                  const SizedBox(height: 50),
                                  SignupButton(cubit.submitFormEvent),
                                  const SizedBox(height: 30),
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
            return const LoadingScreen();
          }

        },
      ),
    );
  }
}