import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/main/controller/cubit.dart';
import 'package:onboarding/main/controller/states.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';

import '../../home/controller/cubit.dart';



class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainCubit()),
        BlocProvider(create: (_) => HomeCubit()..GetUserLocalData()),
      ],
      child: BlocConsumer<MainCubit, MainState>(
        listener: (context, state) => {},
        builder: (context, state) {
            MainCubit cubit = MainCubit.get(context);
            return Scaffold(
              appBar: AppComponents.fitkitAppBar(),
              extendBody: true,
              body: AppConsts.screens[cubit.navBarIndex],
              bottomNavigationBar: AppComponents.BottomNavBar(
                  cubit.navBarIndex,
                  cubit.ToggleNavBar,
                  cubit.navBarKey,
                  context
              ),
            );

        }

      )
    );
  }

}