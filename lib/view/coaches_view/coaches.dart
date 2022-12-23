import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/view/coaches_view/components/coaches_items.dart';
import 'package:onboarding/view/coaches_view/components/coaches_top.dart';
import 'package:onboarding/view_model/main_view_model/main_cubit.dart';
import '../../shared/components/animated_opacity_widget.dart';
import '../../shared/components/no_internet.dart';
import '../../shared/components/page_title.dart';
import '../../shared/components/search_bar.dart';
import '../../shared/constants/string_consts.dart';
import '../../view_model/coaches_view_model/coaches_cubit.dart';
import '../../view_model/coaches_view_model/coaches_states.dart';
import 'components/coaches_error.dart';

class CoachesScreen extends StatelessWidget {
  const CoachesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var mainCubit = MainCubit.get(context);
    return BlocProvider(
        create: (context) => CoachesCubit()..GetCoachesData(mainCubit),
        child: BlocConsumer<CoachesCubit,CoachesStates>(
            listener: (context, state) => {},
            builder: (context, state) {
              CoachesCubit cubit = CoachesCubit.get(context);

              if(state is! CoachesLoadingState && cubit.isConnected) {
                return Scaffold(
                      body: RefreshIndicator(
                        onRefresh: (){return cubit.GetCoachesData(mainCubit, refresh: true);},
                        child: SingleChildScrollView(
                          child: AnimatedOpacityTransition(
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CoachesTop(
                                      title: const PageTitle(StringConsts.coachesTitle),
                                      searchBar: SearchBar(cubit.searchChangeEvent)
                                  ),
                                  CoachesItems(
                                    coaches: cubit.viewCoaches,
                                  ),
                                  CoachesError(cubit.coachesErrorMessage),
                                ],
                              ),
                          ),
                        ),
                      )
                  );
              }

              else if (state is! CoachesLoadingState && !cubit.isConnected) {
                return NoInternetScreen((){cubit.GetCoachesData(mainCubit);});
              }

              else { return const LoadingScreen(); }
            }
        )
    );
  }

}