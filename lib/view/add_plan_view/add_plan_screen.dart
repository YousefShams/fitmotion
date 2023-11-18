import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_exercise_day_page.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_general_page.dart';
import 'package:onboarding/view_model/add_plan_view_model/cubit.dart';
import 'package:onboarding/view_model/add_plan_view_model/state.dart';

import '../../shared/components/wavy_title.dart';
import '../../shared/constants/app_strings.dart';

class AddPlanScreen extends StatelessWidget {
  const AddPlanScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddPlanCubit(UserRepository(LocalApi(), RemoteApi()))..init(),
      child: BlocBuilder<AddPlanCubit, AddPlanState>(
        builder: (cubitContext, state) {
          final cubit = AddPlanCubit.get(cubitContext);
          return (state is AddPlanLoadingState) ? const LoadingScreen() :
          Scaffold(
            appBar: FitkitAppBarWithBack(context),
            resizeToAvoidBottomInset: false,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const WavyTitle(title: AppStrings.addPlan),
                Expanded(
                  child: PageView(
                    controller: cubit.pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    pageSnapping: false,
                    children: [
                      AddPlanGeneralPage(cubit: cubit),
                      AddPlanExercisePage(cubit: cubit)
                    ],
                  ),
                ),
              ],
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.all(20),
              child: DefaultButton(
                text: cubit.buttonText, 
                onPressed: () { cubit.onButtonPressed(context); }
              ),
            ),
          );
        },
      ),
    );

  }
}

