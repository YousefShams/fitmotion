import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_animation.dart';
import 'package:onboarding/shared/components/wavy_title.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/default_progress_container.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/exercise_chart.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/weight_chart.dart';
import '../../../../shared/components/loading_screen.dart';
import '../../../../shared/components/progress_data.dart';
import '../../../../view_model/profile_view_model/profile_cubit.dart';
import '../../../../view_model/profile_view_model/profile_states.dart';
import 'accuracy.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage( {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(create: (BuildContext context)=> ProfileCubit(
        UserRepository(LocalApi(),RemoteApi()))..getUser()..getChartTrackers(),
      child:  BlocBuilder<ProfileCubit,ProfileStates>(
        builder: (context, state){
          ProfileCubit cubit = ProfileCubit.get(context); //call object from bloc
          if(state is ProfileLoadingState) { return const LoadingScreen(); }
          else {
            return Scaffold(
              appBar: FitkitAppBarWithBack(context),
              backgroundColor: Colors.grey[50],
              body: SingleChildScrollView(
                child: Column(
                    children: [
                      const WavyTitle(title: "Progress"),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0,0,0,25),
                        child: Column(
                          children: [
                            UserAccuracy(accuracy: cubit.user.accuracy,),
                            DefaultAnimationWidget(
                              offsetStartX: 25,
                              child: ProgressContainer(
                                margin : const EdgeInsets.fromLTRB(10, 20, 10, 0),
                                child: Column(
                                  children: [
                                    UserLevel(
                                      icon: Icons.leaderboard,
                                      level:cubit.user.level.toDouble(),
                                      text: 'Fit Level',
                                    ),
                                    const SizedBox(height: 30,),
                                    TimeSpent(
                                      icon: Icons.access_time_rounded,
                                      duration: cubit.user.secondsSpent,
                                      text: 'Time Spent',
                                    ),
                                    const SizedBox(height: 30,),
                                    Calories(
                                      icon: Icons.light_mode_outlined,
                                      text: 'Calories Burnt',
                                      secondsSpent: cubit.user.calories,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      ExerciseChart(
                        data: cubit.trackers,
                        maxValue: cubit.maxYValueChart.toDouble()
                      ),
                      WeightChart(
                        data: cubit.user.weights,
                        maxValue: (cubit.user.weights.isEmpty)
                            ? 200.0
                            : cubit.user.weights.map((e) => e.weight).max.toDouble(),
                        controller: cubit.weightController,
                        onWeightSubmit: cubit.submitNewWeight,
                      ),
                      const SizedBox(height: 20)
                    ]
                ),
              )
            );
          }

        },
      ),
    );
  }
  }


