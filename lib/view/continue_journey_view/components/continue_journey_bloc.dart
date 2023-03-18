import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/calculator_repository.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/view_model/continue_journey_view_model/continue_journey_cubit.dart';

import '../../../view_model/continue_journey_view_model/continue_journey_states.dart';

class ContinueJourneyBloc extends StatelessWidget {
  final Function(ContinueJourneyCubit cubit) builder;
  const ContinueJourneyBloc({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContinueJourneyCubit(UserRepository(LocalApi(), RemoteApi()),
        CalculatorRepository()
      )..getRecommendedPoses(),
      child: BlocBuilder<ContinueJourneyCubit,ContinueJourneyState>(
        builder: (context, state) {
         ContinueJourneyCubit cubit = ContinueJourneyCubit.get(context);
         return builder(cubit);
        }
      ),
    );
  }
}
