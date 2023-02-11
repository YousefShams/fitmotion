import 'package:flutter/material.dart';
import 'package:onboarding/model/activity_model.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'components/continue_journey_bar.dart';
import 'components/continue_journey_button.dart';
import 'components/continue_journey_items_list.dart';
import 'components/continue_journey_title.dart';


class ContinueJourneyScreen extends StatelessWidget {
  const ContinueJourneyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Activity> poses = ModalRoute.of(context)!.settings.arguments as List<Activity>;
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ContinueJourneyTitle(),
            ContinueJourneyBar(exercisesLength: poses.length),
            ContinueJourneyItemsView(poses: poses),
          ],
        ),
      ),
      bottomNavigationBar: const ContinueJourneyButton(),
    );
  }
}
