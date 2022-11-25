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
    return CurvedNavigationBar(
      key: navKey,
      color: AppStyles.navBarColor,
      buttonBackgroundColor: AppStyles.navBarActiveColor,
      backgroundColor: Colors.transparent,
      index: index,
      height: 55,
      onTap: (index){ function(index, mainContext); },
      items: const [
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.rankingStar)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.userNinja)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.house)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.dumbbell)
        ),
        CircleAvatar(
            radius: 15,
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            child: FaIcon(FontAwesomeIcons.solidUser)
        ),
      ],
    );
  }
}