import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/view/signup_view/components/signup_goals_radio.dart';
import 'package:onboarding/view/signup_view/components/signup_password.dart';
import '../../shared/services/utils.dart';
import '../../view_model/signup_view_model/signup_cubit.dart';
import '../../view_model/signup_view_model/signup_states.dart';
import 'components/signup_age_slider.dart';
import 'components/signup_gender_radio.dart';
import 'components/signup_logo.dart';
import 'components/signup_text_field.dart';
import 'components/signup_title.dart';
import 'components/signup_upload_row.dart';
import 'components/signup_weight_slider.dart';


class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupCubit(),
      child: BlocConsumer<SignupCubit, SignupState>(
        listener: (context, state) {
          if (state is SignUpErrorState) {
            Utils.showToastMessage(state.error.toString());
          } else if (state is ValidationErrorState) {
            Utils.showToastMessage(AppStrings.validationError);
          }
        },
        builder: (cubitContext, state) {
          final cubit = SignupCubit.get(cubitContext);
          if(state is! SignUpLoadingState) {
            return Scaffold(
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20,20,20,0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: PageView(
                            controller: cubit.pageController,
                            physics: const NeverScrollableScrollPhysics(),
                            pageSnapping: false,
                            children: [
                              SingleChildScrollView(
                                child: Form(
                                  key: cubit.formKey,
                                  child: Column(
                                    children: [
                                      const SizedBox(height: 10),
                                      const SignupLogo(),
                                      const SignupTitle(),
                                      SignupTextField(AppStrings.fullName, cubit),
                                      SignupTextField(AppStrings.email, cubit),
                                      SignupPassword(cubit: cubit),
                                    ],
                                  ),
                                ),
                              ),
                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 10),
                                    SignupGenderRadio(cubit.gender, cubit.genderToggleEvent),
                                    SignupGoalsRadio(cubit.goal, cubit.goalToggleEvent),
                                    SignupAgeSlider(cubit.age, cubit.ageChangeEvent),
                                    SignupWeightSlider(cubit.weight, cubit.weightChangeEvent),
                                    SignupUploadImageRow(cubit),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Visibility(
                                visible : cubit.currentPage != 0,
                                child: FloatingActionButton(
                                  onPressed: () { cubit.onPageChange(false,context); },
                                  elevation: 0,
                                  child: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white,),
                                ),
                              ),
                              const Spacer(),
                              FloatingActionButton(
                                onPressed: state is ImageUploadLoadingState
                                    ? null :() { cubit.onPageChange(true,context);},
                                elevation: 0,
                                backgroundColor: state is ImageUploadLoadingState
                                    ? Colors.grey : null,
                                child: Icon(
                                  (cubit.currentPage==cubit.maxPageIndex)
                                    ? Icons.check_rounded
                                    : Icons.arrow_forward_ios_rounded,
                                  color: Colors.white
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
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