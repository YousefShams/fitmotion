import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/loading_screen.dart';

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
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const PageTitle("Find your coach"),
                                  const SizedBox(height: 10),
                                  SearchBar(cubit.searchChangeEvent),
                                  const SizedBox(height: 15),
                                  ListView.separated(
                                      physics: const NeverScrollableScrollPhysics() ,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) => CoachItem(cubit.viewCoaches[index]),
                                      separatorBuilder: (context, index) => const SizedBox(height: 25),
                                      itemCount: cubit.viewCoaches.length
                                  ),
                                  CoachesError(cubit.coachesErrorMessage),
                                  const SizedBox(height: 20,)
                                ],
                              ),
                            )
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