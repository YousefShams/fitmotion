import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/exercise_chart.dart';
import 'package:onboarding/view/profile_view/profile_pages/progress/weight_chart.dart';
import '../../../../shared/components/loading_screen.dart';
import '../../../../shared/components/page_title.dart';
import '../../../../shared/components/progress_data.dart';
import '../../../../shared/components/wave_shape.dart';
import '../../../../shared/styles/app_styles.dart';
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
              body: SingleChildScrollView(
                child: Column(
                    children: [
                      WavyConatiner(
                        child: Container(
                          width: double.infinity,
                          color: AppStyles.navBarColor,
                          height: 115,
                          padding: const EdgeInsets.only(left: 20, top: 15),
                          child: const PageTitle("Progress"),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20,0,20,50),
                        child: Column(
                          children: [
                            const SizedBox(height: 40,),
                            UserAccuracy(accuracy: cubit.user.accuracy,),
                            const SizedBox(height: 70,),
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
                      )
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


