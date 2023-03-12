import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'components/continue_journey_bar.dart';
import 'components/continue_journey_bloc.dart';
import 'components/continue_journey_button.dart';
import 'components/continue_journey_items_list.dart';
import 'components/continue_journey_title.dart';


class ContinueJourneyScreen extends StatelessWidget {
  const ContinueJourneyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ContinueJourneyBloc(
      builder : (cubit) =>
          Scaffold(
            appBar: FitkitAppBarWithBack(context),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const ContinueJourneyTitle(),
                  ContinueJourneyBar(exercisesSeconds: cubit.getSeconds(), exercisesLength: cubit.poses.length,),
                  ContinueJourneyItemsView(poses: cubit.poses),
                ],
              ),
            ),
            bottomNavigationBar: ContinueJourneyButton(onPressed: cubit.onStartPressed,),
          )
    );
  }
}
