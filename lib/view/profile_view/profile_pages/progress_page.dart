import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';

import '../../../shared/components/progress_data.dart';
import '../accuracy.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
              children:const [
                SizedBox(height: 40,),
                UserAccuracy(),
                SizedBox(height: 100,),
                UserLevel(icon: Icons.leaderboard, text: 'Your Level',),
                SizedBox(height: 30,),
                TimeSpent(icon: Icons.access_time_rounded, text: 'Time Spent', duration: '120 min/day',),
                SizedBox(height: 30,),
                Calories(calories: '50 kcal', icon: Icons.light_mode_outlined, text: 'Calories Burnt',),
              ]
          ),
        ),
      ),
    );
  }
  }