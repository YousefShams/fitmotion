// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/Onboard/View/Components/onboard_components.dart';
import 'package:onboarding/shared/constants/AppConsts.dart';
import '../Controller/cubit.dart';
import '../Controller/onboard_states.dart';

class Onboard extends StatelessWidget {
  const Onboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => OnboardCubit()..initDatabase(),
        child: BlocConsumer<OnboardCubit, OnboardStates>(
            listener: (context, state) {},
            builder: (context, state) {
              var cubit = OnboardCubit.get(context);

              var pageController =
                  PageController(initialPage: cubit.counter - 1);
              if (state is! DatabaseLoadingState) {
                return Scaffold(
                    body: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PagesContainer(pageController, AppConsts.onBoard.length),
                      Row(
                        children: [
                          PageIndicator(
                              pageController, AppConsts.onBoard.length),
                          const Spacer(),
                          NextPageButton(pageController, cubit)
                        ],
                      )
                    ],
                  ),
                ));
              } else {
                return Container(
                  color: Colors.white,
                );
              }
            }));
  }
}







//Cubit
/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/Onboard/View/Components/onboard_components.dart';
import 'package:onboarding/shared/constants/AppConsts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../Controller/cubit.dart';
import '../Controller/onboard_states.dart';

class Onboard extends StatelessWidget {

  Onboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context)=> OnboardCubit()..initDatabase(),
        child: BlocConsumer<OnboardCubit, OnboardStates>(
            listener: (context,state){},
            builder: (context,state) {
              var cubit= OnboardCubit.get(context);
              if ( state is! DatabaseLoadingState ) {
                   return Scaffold(
                    body: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PagesContainer(
                              cubit.pageController, AppConsts.onBoard.length),
                          Row(
                            children: [
                              PageIndicator(cubit.pageController,
                                  AppConsts.onBoard.length),
                              const Spacer(),
                              NextPageButton(cubit.pageController, cubit)
                            ],
                          )
                        ],
                      ),
                    )
                );
              }
              else {
                return Container(color: Colors.white);
              }
            }
            )
    );
  }
}

 */


//No Cubit

/*

class Onboard extends StatelessWidget {

  Onboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var pageController =PageController();
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PagesContainer(
                  pageController, AppConsts.onBoard.length),
              Row(
                children: [
                  PageIndicator(pageController,
                      AppConsts.onBoard.length),
                  const Spacer(),
                  //NextPageButton(pageController)
                ],
              )
            ],
          ),
        )
    );
  }
}
*/