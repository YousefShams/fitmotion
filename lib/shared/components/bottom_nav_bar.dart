import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../styles/AppStyles.dart';

class BottomNavBar extends StatelessWidget {

  final int index;
  final Function function;
  final GlobalKey navKey;
  final BuildContext mainContext;

  const BottomNavBar(this.index, this.function, this.navKey, this.mainContext, {super.key});

  @override
  Widget build(BuildContext context) {
    const double navItemRadius = 25;
    return CurvedNavigationBar(
      key: navKey,
      color: AppStyles.navBarColor,
      buttonBackgroundColor: AppStyles.navBarActiveColor,
      backgroundColor: Colors.transparent,
      index: index,
      height: 55,
      onTap: (index){ function(index, mainContext); },
      items:  [
        CircleAvatar(
            radius: (index==0) ? navItemRadius : navItemRadius/2,
            foregroundColor: (index==0) ? AppStyles.primaryColor : Colors.black,
            backgroundColor:  (index==0) ? Colors.black : Colors.transparent,
            child: const FaIcon(FontAwesomeIcons.rankingStar)
        ),
        CircleAvatar(
            radius: (index==1) ? navItemRadius : navItemRadius/2,
            foregroundColor: (index==1) ? AppStyles.primaryColor : Colors.black,
            backgroundColor:  (index==1) ? Colors.black : Colors.transparent,
            child: const FaIcon(FontAwesomeIcons.userNinja)
        ),
        CircleAvatar(
            radius: (index==2) ? navItemRadius : navItemRadius/2,
            foregroundColor: (index==2) ? AppStyles.primaryColor : Colors.black,
            backgroundColor:  (index==2) ? Colors.black : Colors.transparent,
            child: const FaIcon(FontAwesomeIcons.house)
        ),
        CircleAvatar(
            radius: (index==3) ? navItemRadius : navItemRadius/2,
            foregroundColor: (index==3) ? AppStyles.primaryColor : Colors.black,
            backgroundColor:  (index==3) ? Colors.black : Colors.transparent,
            child: const FaIcon(FontAwesomeIcons.dumbbell)
        ),
        CircleAvatar(
            radius: (index==4) ? navItemRadius : navItemRadius/2,
            foregroundColor: (index==4) ? AppStyles.primaryColor : Colors.black,
            backgroundColor:  (index==4) ? Colors.black : Colors.transparent,
            child: const FaIcon(FontAwesomeIcons.solidUser)
        ),
      ],
    );
  }
}