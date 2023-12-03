import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/privacy_policy_text.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import '../../../repository/authentication_repository.dart';
import '../../../shared/components/default_button.dart';
import '../../../shared/components/page_transition.dart';
import '../../../shared/components/policies_screen.dart';
import '../../../shared/styles/app_styles.dart';

class ProfilePageBody extends StatelessWidget {
  const ProfilePageBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        const  SizedBox(height: 20),
        Divider(color: Colors.blueGrey[50]!.withOpacity(0.5), height: 0),
        ProfileMenuWidget(title: 'Progress', icon: Icons.arrow_upward_sharp,
          onPress: () {
            Navigator.pushNamed(context, AppRoutes.progressRoute);
          },),
        Divider(color: Colors.blueGrey[50]!.withOpacity(0.5), height: 0),
        //ProfileMenuWidget(title: 'Edit Profile', icon: Icons.edit, onPress: () { Navigator.pushReplacementNamed(context, AppRoutes.editProfileRoute); },),
        //Divider(color: Colors.blueGrey[50]!.withOpacity(0.5), height: 0),
        ProfileMenuWidget(title: 'Settings', icon: Icons.settings, onPress: () { Navigator.pushNamed(context, AppRoutes.settingsRoute); },),
        Divider(color: Colors.blueGrey[50]!.withOpacity(0.5), height: 0),
        ProfileMenuWidget(title: privacyPolicyTitle, icon: Icons.lock,
          onPress: () {
            Navigator.push(context, PageTransition(
                const PolicyScreen(title: privacyPolicyTitle, text:privacyPolicyText)));
          },),
        Divider(color: Colors.blueGrey[50]!.withOpacity(0.5), height: 0),
        const SizedBox(height: 60),
        DefaultButton(
          icon: Icons.logout, bellSound: false,
          text: "Logout", size: 18, onPressed: (){
          AuthRepository().logoutUser().then((_) =>
              Navigator.pushReplacementNamed(context, AppRoutes.loginRoute));
        },)
      ],
    );
  }
}


class ProfileMenuWidget extends StatelessWidget {
  const ProfileMenuWidget({
    required this.title,
    required this.onPress,
    this.icon,
    this.endIcon=true,
    this.textColor,
    this.backgroundColor,
    this.width,
    this.height,


    Key? key,
  }) : super(key: key);
  final String title;
  final IconData? icon;
  final VoidCallback onPress;
  final bool endIcon;
  final double? width;
  final double? height;
  final Color? textColor;
  final Color? backgroundColor;


  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),
        child: Icon(icon, color: AppStyles.primaryColorDarker, size: 30,),
      ),
      title: Text(title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      trailing:endIcon? Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.blueGrey[50]!.withOpacity(0.7),
        ),
        child: Icon(
          Icons.arrow_forward_ios_rounded,
          color: Colors.blueGrey[400],
          size: 18,
        ),
      ):null,
    );
  }
}