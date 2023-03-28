import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'components/continue_journey_bar.dart';
import 'components/continue_journey_bloc.dart';
import 'components/continue_journey_button.dart';
import 'components/continue_journey_items_list.dart';
import 'components/continue_journey_no_poses.dart';
import 'components/continue_journey_title.dart';


class ContinueJourneyScreen extends StatelessWidget {
  const ContinueJourneyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ContinueJourneyBloc(
      builder : (cubit) {
        final noPoses = cubit.poses.isEmpty;
        return Scaffold(
          appBar: FitkitAppBarWithBack(context),
          bottomNavigationBar: (!noPoses) ? ContinueJourneyButton(onPressed: cubit.onStartPressed) : null,
          body: SingleChildScrollView(
            child: Column(
              children: [
                const ContinueJourneyTitle(),
                (!noPoses) ? ContinueJourneyBar(exercisesSeconds: cubit.getSeconds(), exercisesLength: cubit.poses.length,) : const SizedBox.shrink(),
                (!noPoses) ? ContinueJourneyItemsView(poses: cubit.poses) : const SizedBox.shrink(),
                (noPoses)  ? const ContinueJourneyNoPoses() : const SizedBox.shrink(),
              ],
            ),
          ),
        );
      }
    );
  }
}
