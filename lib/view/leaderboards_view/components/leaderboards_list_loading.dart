import 'package:flutter/material.dart';
import 'package:onboarding/view_model/leaderboards_view_model/leaderboards_states.dart';

class LeaderboardListLoadingIndicator extends StatelessWidget {
  final LeaderboardsState state;
  const LeaderboardListLoadingIndicator({Key? key, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: state is LeaderboardsListLoadingState,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.only(bottom: 70),
        child: const CircularProgressIndicator(strokeWidth: 6,),
      ),
    );
  }
}
