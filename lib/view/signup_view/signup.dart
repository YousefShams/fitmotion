import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/view/signup_view/components/signup_music_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/constants/general_constants.dart';
import 'package:fitmotion/view/onboard_view/components/page_indicator.dart';
import 'package:fitmotion/view/signup_view/components/signup_bottom_buttons.dart';
import 'package:fitmotion/view/signup_view/components/signup_goals.dart';
import 'package:fitmotion/view/signup_view/components/signup_level.dart';
import 'package:fitmotion/view/signup_view/components/signup_password.dart';
import '../../shared/services/utils.dart';
import '../../view_model/signup_view_model/signup_cubit.dart';
import '../../view_model/signup_view_model/signup_states.dart';
import 'components/signup_height_slider.dart';
import 'components/signup_gender.dart';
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
      create: (_) => SignupCubit(UserRepository(LocalApi(), RemoteApi()))..initScrollListeners(),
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
          if(state is! SignUpLoadingState && state is! SignupMusicLoadingState) {
            return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                leading: cubit.currentPage==0 ? const SizedBox() : IconButton(onPressed: (){
                  cubit.onPageChange(false, context);
                }, icon: const Icon(Icons.arrow_back_ios_rounded)),
                title: PageIndicator(cubit.pageController,cubit.maxPageIndex+1),
              ),
                body: SafeArea(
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
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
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
                            ),
                            SignupGender(
                              cubit.gender, cubit.genderToggleEvent,
                              scrollController: cubit.genderController,
                              genderOffset: cubit.genderScrollPercentage,
                              onScrollTap: cubit.onGenderDrag,
                              isScrollEnd: cubit.isGenderDragEnd,
                            ),
                            SignupGoals(cubit.goal, cubit.goalToggleEvent),
                            SignupQuestion(
                                currentValue: cubit.initialLevel,
                                changeEvent: cubit.levelToggleEvent,
                                questionTitle: "What's your current level?",
                                answerValues: GeneralConstants.initialLevelValues,
                                answerTitles: const ["Beginner", "Intermediate", "Advanced"],
                                answerSubtitles: const ["3-5 push-ups", "6-9 push-ups", "10 or more push-ups"],
                                answerAssets: const [AssetsData.signupBeginner,
                                  AssetsData.signupIntermediate,AssetsData.signupAdvanced]
                            ),
                            SignupQuestion(
                                currentValue: cubit.initialActivityLevel,
                                changeEvent: cubit.activityLevelToggleEvent,
                                questionTitle: "Describe how much you are active.",
                                answerValues: GeneralConstants.initialLevelValues,
                                answerTitles: const ["Rarely Active", "Moderately Active", "Highly Active"],
                                  answerSubtitles: const ["I rarely walk or exercise",
                                    "I exercise or walk a few times each week",
                                    "I love working out, and i like to get more exercises"],
                                answerAssets: const [AssetsData.signupLowActivity,
                                  AssetsData.signupModerateActivity,AssetsData.signupHeavyActivity]
                            ),
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 30),
                                  SignupHeightSlider(cubit.height, cubit.heightChangeEvent),
                                  SignupWeightSlider(cubit.weight, cubit.weightChangeEvent),
                                  SignupUploadImageRow(cubit),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SignupBottomButtons(cubit: cubit, state: state)
                    ],
                  ),
                )
            );
          }

          else if (state is SignupMusicLoadingState) {
            return SignupMusicLoading(downloadPercentage: cubit.musicDownloadedPercentage,
            loadingStartTime: cubit.loadingStartTime);
          }

          else {
            return const LoadingScreen();
          }

        },
      ),
    );
  }
}