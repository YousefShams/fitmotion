import 'package:fitmotion/shared/components/wavy_title.dart';
import 'package:flutter/cupertino.dart';

import '../../../shared/components/page_title.dart';
import '../../../shared/components/wave_shape.dart';
import '../../../shared/styles/app_styles.dart';

class LeaderboardsTitle extends StatelessWidget {
  const LeaderboardsTitle({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return const WavyTitle(title: 'Leaderboards');
  }
}
