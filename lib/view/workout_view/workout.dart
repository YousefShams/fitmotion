// ignore_for_file: curly_braces_in_flow_control_structures
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view/workout_view/components/workout_pages_container.dart';
import 'package:onboarding/view/workout_view/components/workout_tap_bar.dart';
import '../../view_model/workout_view_model/workout_cubit.dart';
import '../../view_model/workout_view_model/workout_states.dart';

class WorkoutScreen extends StatelessWidget {
  final int selectedPage;
  const WorkoutScreen(this.selectedPage, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WorkoutCubit()..getExercises(),
      child: BlocBuilder<WorkoutCubit,WorkoutState>(
          builder: (context, state) {
            var cubit = WorkoutCubit.get(context);
            if(state is WorkoutLoadingState) return const LoadingScreen();
            else {
              return Scaffold(
              appBar: FitkitAppBarWithBack(context),
              body: DefaultTabController(
                initialIndex: selectedPage,
                length: 2,
                child: AnimatedOpacityTransition(
                    Container(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AssetsData.dumbellsImage),
                          repeat: ImageRepeat.repeat,
                          opacity: 0.4
                        )
                      ),
                      child: Column(
                        children: [
                          const WorkoutTapBar(),
                          WorkoutPagesContainer(
                            yogaData: cubit.yogaDataView,
                            fitnessData: cubit.fitnessDataView
                          ),
                        ],
                      ),
                    )
                ),
              ),
            );
            }
          }
      ),
    );
  }

}