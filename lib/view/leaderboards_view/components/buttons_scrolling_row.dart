import 'package:flutter/cupertino.dart';
import '../../../view_model/leaderboards_view_model/leaderboards_cubit.dart';
import 'leaderboards_buttons.dart';


class ButtonsScrollingRow extends StatelessWidget {
  final Function onViewAllPressed;
  final LeaderboardsCubit leaderboardsCubit;
  const ButtonsScrollingRow({Key? key, required this.onViewAllPressed, required this.leaderboardsCubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'All', onPressed: () {
              leaderboardsCubit.updateViewUsers(1);
            },color: leaderboardsCubit.currentButtonNumber==1? Color(0xFF00FF92) : Color(0xFFDBEDE7),
                textColor: leaderboardsCubit.currentButtonNumber == 1 ? Color(0xFFFFFFFF) : Color(0xFF485D68)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'Top 1000', onPressed: () {
              leaderboardsCubit.updateViewUsers(2);
            },color: leaderboardsCubit.currentButtonNumber==2? Color(0xFF00FF92) : Color(0xFFDBEDE7),
              textColor: leaderboardsCubit.currentButtonNumber == 2 ? Color(0xFFFFFFFF) : Color(0xFF485D68),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'Top 100', onPressed: () {
              leaderboardsCubit.updateViewUsers(3);
            },color: leaderboardsCubit.currentButtonNumber==3? Color(0xFF00FF92) : Color(0xFFDBEDE7),
              textColor: leaderboardsCubit.currentButtonNumber == 3 ? Color(0xFFFFFFFF) : Color(0xFF485D68),
          ),
          ),
    ],
      ),
    );

  }
}
