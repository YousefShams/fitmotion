import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import '../../../repository/authentication_repository.dart';
import '../../../shared/components/default_button.dart';
import '../../../shared/styles/AppStyles.dart';

class ProfilePageBody extends StatelessWidget {
  const ProfilePageBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        // ElevatedButton(
        //   onPressed: (){Navigator.pushNamed(context, AppRoutes.editProfileRoute);},
        //   style: ElevatedButton.styleFrom(
        //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        //     backgroundColor: AppStyles.primaryColorDarker,
        //     shape: const StadiumBorder(),
        //   ),
        //   child:  const Text('Edit Profile',
        //     style:TextStyle(
        //       color: Colors.white,
        //       fontSize: 15,
        //       fontWeight: FontWeight.bold,
        //     ),
        //   ),
        //
        // ),
        const  SizedBox(height: 35,),
        const Divider(color: Colors.grey,),
        ProfileMenuWidget(title: 'Progress', icon: Icons.arrow_upward_sharp,
          onPress: () {
            Navigator.pushNamed(context, AppRoutes.progressRoute);
          },),
        const Divider(color: Colors.grey,),
        ProfileMenuWidget(title: 'Edit Profile', icon: Icons.edit, onPress: () { Navigator.pushReplacementNamed(context, AppRoutes.editProfileRoute); },),
        const Divider(color: Colors.grey,),
        ProfileMenuWidget(title: 'Notifications', icon: Icons.notifications, onPress: () { Navigator.pushNamed(context, AppRoutes.notificationRoute); },),
        const Divider(color: Colors.grey,),
        const SizedBox(height: 40),
        DefaultButton(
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
          color: Colors.grey.withOpacity(0.1),
        ),
        child: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey,
          size: 18,
        ),
      ):null,
    );
  }
}