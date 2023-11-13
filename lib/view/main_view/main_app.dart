import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:showcaseview/showcaseview.dart';
import '../../data/local/local_api.dart';
import '../../data/network/remote_api.dart';
import '../../repository/recommendation_repository.dart';
import '../../repository/user_repository.dart';
import '../../shared/components/bottom_nav_bar.dart';
import '../../shared/components/loading_screen.dart';
import '../../view_model/main_view_model/main_cubit.dart';
import '../../view_model/main_view_model/main_states.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) =>
        MainCubit(RecommendationRepository(), UserRepository(LocalApi(), RemoteApi()), LocalApi())
          ..playWelcomeSound()
          ..GetUserLocalData()
        ),
      ],

      child: BlocConsumer<MainCubit, MainState>(
        listener: (context, state) {},
        builder: (context, state) {
            MainCubit cubit = MainCubit.get(context);

            if (state is DatabaseLoadingState) {
              return const LoadingScreen();
            }

            else {
              return ShowCaseWidget(
                builder: Builder(builder: (context) =>
                    Scaffold(
                      appBar: FitkitAppBar(context),
                      extendBody: true,
                      body: cubit.body,
                      bottomNavigationBar: BottomNavBar(
                        cubit.navBarIndex,
                        cubit.ToggleNavBar,
                        cubit.navBarKey,
                        context,
                      ),
                    )
                )
              );
            }
        }
      )
    );
  }

}