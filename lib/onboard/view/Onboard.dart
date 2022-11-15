import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/onboard/controller/cubit.dart';
import 'package:onboarding/onboard/controller/onboard_states.dart';

import '../../shared/components/app_components.dart';
import '../../shared/constants/app_consts.dart';
import 'components/onboard_components.dart';

class OnboardScreen extends StatelessWidget {

  const OnboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => OnboardCubit()..initDatabase(),
        child: BlocConsumer<OnboardCubit, OnboardStates>(

            listener: (context, state) {},
            builder: (context, state) {

              var cubit = OnboardCubit.get(context);
              var pageController = PageController(initialPage: cubit.counter - 1);

              if (state is! DatabaseLoadingState) {
                return Scaffold(
                    body: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PagesContainer(pageController, AppConsts.onBoard.length, cubit),
                          OnboardBottom(cubit: cubit, pagesLength: 3, pageController: pageController, context : context),
                        ],
                      ),
                    )
                );
              }

              else {
                return const LoadingScreen();
              }
            }));
  }
}