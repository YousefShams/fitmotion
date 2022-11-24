import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/main/controller/cubit.dart';
import 'package:onboarding/main/controller/states.dart';
import 'package:onboarding/shared/components/branding_image.dart';
import 'package:onboarding/shared/constants/app_routes.dart';

import '../../shared/components/bottom_nav_bar.dart';
import '../../shared/components/loading_screen.dart';



class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainCubit()..GetUserLocalData()),
      ],
      child: BlocConsumer<MainCubit, MainState>(
        listener: (context, state) => {},
        builder: (context, state) {
            MainCubit cubit = MainCubit.get(context);
            if (state is DatabaseLoadingState) {
              return const LoadingScreen();
            }

            else {
              return Scaffold(
                appBar: AppBar(
                  title: const BrandingImage(),
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      )
                  ),
                  toolbarHeight: 65,
                ),
                extendBody: true,
                body: AppRoutes.screens[cubit.navBarIndex],
                bottomNavigationBar: BottomNavBar(
                    cubit.navBarIndex,
                    cubit.ToggleNavBar,
                    cubit.navBarKey,
                    context
                ),
              );
            }


        }

      )
    );
  }

}