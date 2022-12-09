import 'package:flutter/material.dart';
import '../../shared/components/app_bar.dart';
import 'components/accuracy.dart';
import 'components/user_info.dart';
import 'components/caloriesburnt.dart';
import 'components/time_spent.dart';
import 'components/user_level.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20,),
          UserInfo(),
          SizedBox(height: 50,),
          UserAccuracy(),
          SizedBox(height: 30,),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserLevel(),
              SizedBox(height: 30,),
              TimeSpent(),
              SizedBox(height: 30,),
              caloriesBurnt(),
            ],
          )
        ],
      ),
    );

  }

}
















