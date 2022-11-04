import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/app_components.dart';
import '../../main/controller/cubit.dart';
import '../../main/controller/states.dart';
import '../controller/cubit.dart';
import '../controller/states.dart';
import 'components/home_compnents.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context,state)=> {},
      builder: (context,state) {
        HomeCubit cubit = HomeCubit.get(context);
        return BlocConsumer<MainCubit, MainState>(
        listener: (context,state)=> {},
        builder: (context,state) {
          var key = MainCubit.get(context).navBarKey;
          if(state is HomeLocalDatabaseLoadingState) {
            return AppComponents.LoadingScreen();
          }

          else {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeTitle("${cubit.name}", context),
                    const SizedBox(height: 15),
                    HomeContinue(screenHeight),
                    HomeYoga(screenHeight, (){cubit.ButtonPress(context, key);}),
                    HomeFitness(screenHeight, (){cubit.ButtonPress(context, key);})
                  ],
                ),
              ),
            );
          }
        });

      },
    );











  }

}