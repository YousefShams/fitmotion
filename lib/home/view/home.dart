import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../main/controller/cubit.dart';
import '../../main/controller/states.dart';
import '../../shared/constants/app_routes.dart';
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
                      cubit.navBarKey.currentState!.setPage(AppRoutes.navBarRoutes.indexOf("/workout"));
                    }),
                    HomeFitness(screenHeight, (){
                      cubit.navBarKey.currentState!.setPage(AppRoutes.navBarRoutes.indexOf("/workout"));
                    })
                  ],
                ),
              ),
            );
        });











  }

}