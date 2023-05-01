import 'package:flutter/cupertino.dart';
import 'leaderboards_buttons.dart';

class ButtonsScrollingRow extends StatelessWidget {
  const ButtonsScrollingRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'All', onPressed: () { },color: const Color(0xFF00FF92), textColor: const Color(0xFFFFFFFF),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'Top 1000', onPressed: () { },color: const Color(0xFFDBEDE7), textColor: const Color(0xFF485D68),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18,top: 8,right: 3),
            child: LeaderboardsButtons(text: 'Top 100', onPressed: () {  },color: const Color(0xFFDBEDE7), textColor: const Color(0xFF485D68),),
          ),
        ],
      ),
    );

  }
}
