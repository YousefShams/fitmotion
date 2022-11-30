import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import 'package:onboarding/view_model/main_view_model/main_states.dart';
import 'components/home_compnents.dart';




class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    return BlocBuilder<MainCubit, MainState>(
        builder: (context,state) {
          var cubit = MainCubit.get(context);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeTitle("${cubit.userData?.name}", context),
                    const SizedBox(height: 15),
                    HomeContinue(screenHeight),
                    HomeYoga(screenHeight, (){
                      cubit.navBarKey.currentState!.setPage(AppRoutes.navBarRoutes.indexOf(AppRoutes.workoutYogaRoute));
                    }),
                    HomeFitness(screenHeight, (){
                      cubit.navBarKey.currentState!.setPage(AppRoutes.navBarRoutes.indexOf(AppRoutes.workoutFitnessRoute));
                    })
                  ],
                ),
              ),
            );
        });











  }

}