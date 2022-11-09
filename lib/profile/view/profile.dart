import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'components/profile_compnents.dart';



class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Profile Screen"),
          AppComponents.DefaultButton(
            text: "Logout",
            onPressed: () {
              FirebaseAuth.instance.signOut().then(
                      (value) => Hive.openBox("user")).then(
                      (user) => user.put("isSignedIn", false)
              ).then(
                      (value) => Navigator.pushReplacementNamed(context, "/login"));
          })
        ],
      )
    );
  }

}