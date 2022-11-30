import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/view/coaches_view/components/coaches_items.dart';
import 'package:onboarding/view/coaches_view/components/coaches_top.dart';
import '../../shared/components/no_internet.dart';
import '../../shared/components/page_title.dart';
import '../../shared/components/search_bar.dart';
import '../../view_model/coaches_view_model/coaches_cubit.dart';
import '../../view_model/coaches_view_model/coaches_states.dart';
import 'coach_item.dart';
import 'components/coaches_error.dart';


class CoachesScreen extends StatelessWidget {
  const CoachesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => CoachesCubit()..GetCoachesData(),
        child: BlocConsumer<CoachesCubit,CoachesStates>(
            listener: (context, state) => {},
            builder: (context, state) {
              CoachesCubit cubit = CoachesCubit.get(context);
              if(state is! CoachesLoadingState) {
                if(cubit.isConnected) {
                  return Scaffold(
                      body: RefreshIndicator(
                        onRefresh: cubit.GetCoachesData,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CoachesTop(
                                  title: const PageTitle(
                                      "Find your coach"
                                  ),
                                  searchBar: SearchBar(cubit.searchChangeEvent)
                              ),
                              CoachesItems(
                                  coaches: cubit.viewCoaches,
                                  count: cubit.viewCoaches.length,
                              ),
                              CoachesError(cubit.coachesErrorMessage),
                            ],
                          ),
                        ),
                      )
                  );
                }
                else {
                  return NoInternetScreen(cubit.GetCoachesData);
                }
              }

              else {
                return const LoadingScreen();
              }
            }
        )
    );
  }

}