import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import '../../view_model/onboard_view_model/onboard_cubit.dart';
import '../../view_model/onboard_view_model/onboard_states.dart';
import 'components/onboard_bottom.dart';
import 'components/pages_container.dart';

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
                          PagesContainer(pageController, cubit.onBoard.length, cubit),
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