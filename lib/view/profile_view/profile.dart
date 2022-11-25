import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/constants/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Profile Screen"),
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
      )
    );
  }

}