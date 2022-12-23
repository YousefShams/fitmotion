import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../shared/components/default_button.dart';
import '../../shared/constants/app_routes.dart';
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20,),
          const UserInformation(),
          const SizedBox(height: 50,),
          const UserAccuracy(),
          const SizedBox(height: 30,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const UserLevel(),
              const SizedBox(height: 30,),
              const TimeSpent(),
              const SizedBox(height: 30,),
              const CaloriesBurnt(),
            ],
          ),
          const SizedBox(height: 20),
          DefaultButton(
              text: "Logout",
              onPressed: () {
                FirebaseAuth.instance.signOut().then(
                        (value) => Hive.openBox("user")).then(
                        (user) => user.put("isSignedIn", false)
                ).then(
                        (value) => Navigator.pushReplacementNamed(context, AppRoutes.loginRoute));
              })
        ],
      ),
    );

  }

}
















