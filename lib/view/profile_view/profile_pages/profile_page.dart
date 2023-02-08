import 'package:flutter/material.dart';

import '../profile_page_components/profile_page_body.dart';
import '../profile_page_components/upper_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children:const [
           UpperProfilePage(),
           UserName(),
           SizedBox(height: 5,),
           ProfilePageBody(),
        ],
      ),
    );
  }
}
