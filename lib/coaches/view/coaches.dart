import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/coaches/controller/cubit.dart';
import 'package:onboarding/coaches/view/coach_item.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import '../../shared/components/no_internet.dart';
import '../../shared/components/page_title.dart';
import '../controller/states.dart';
import 'components/coaches_compnents.dart';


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
                                  CoachesSearchBar(cubit.searchChangeEvent),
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