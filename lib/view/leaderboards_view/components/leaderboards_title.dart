import 'package:flutter/cupertino.dart';

import '../../../shared/components/page_title.dart';
import '../../../shared/components/wave_shape.dart';
import '../../../shared/styles/app_styles.dart';

class LeaderboardsTitle extends StatelessWidget {
  const LeaderboardsTitle({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return WavyConatiner(
      child: Container(
        width: double.infinity,
        color: AppStyles.navBarColor,
        height: 115,
        padding: const EdgeInsets.only(left: 20, top: 15),
        child: const PageTitle("Leaderboards"),
      ),
    );
  }
}
