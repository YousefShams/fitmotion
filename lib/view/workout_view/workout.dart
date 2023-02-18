import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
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
      create: (context) => WorkoutCubit(),
      child: BlocBuilder<WorkoutCubit,WorkoutState>(
          builder: (context, state) {
            var cubit = WorkoutCubit.get(context);
            return DefaultTabController(
              initialIndex: selectedPage,
              length: 2,
              child: AnimatedOpacityTransition(
                  Column(
                    children: [
                      const WorkoutTapBar(),
                      WorkoutPagesContainer(yogaData: cubit.yogaDataView, fitnessData: cubit.fitnessDataView,),
                    ],
                  )),
            );
          }
      ),
    );
  }

}