import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/view_model/coaches_view_model/coaches_cubit.dart';

import '../../../data/response/response_status.dart';
import '../../../shared/components/animated_opacity_widget.dart';
import '../../../shared/components/loading_screen.dart';
import '../../../shared/components/no_internet.dart';
import '../../../view_model/coaches_view_model/coaches_states.dart';
import '../../../view_model/main_view_model/main_cubit.dart';

class CoachesBody extends StatelessWidget {
  final Function (CoachesCubit cubit) builder;
  const CoachesBody({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var mainCubit = MainCubit.get(context);
    return BlocProvider(
        create: (context) => CoachesCubit()..GetCoachesData(mainCubit),
        child: BlocConsumer<CoachesCubit,CoachesStates>(
            listener: (context, state) => {},
            builder: (context, state) {
              CoachesCubit cubit = CoachesCubit.get(context);
              if(cubit.coaches.status == ResponseStatus.success) {
                return RefreshIndicator(
                  displacement: 100,
                  edgeOffset: 50,
                  onRefresh: (){return cubit.GetCoachesData(mainCubit, refresh: true);},
                  child: Scaffold(
                    body: SingleChildScrollView(
                      child: AnimatedOpacityTransition(
                        builder(cubit),
                      ),
                    ),
                  ),
                );
              }

              else if (cubit.coaches.status == ResponseStatus.error) {
                return NoInternetScreen((){cubit.GetCoachesData(mainCubit);});
              }

              else {
                return const LoadingScreen();
              }
            }
        )
    );
  }
}
