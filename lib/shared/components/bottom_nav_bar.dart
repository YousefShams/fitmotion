import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:onboarding/shared/components/show_case_widget.dart';
import '../../view_model/main_view_model/main_cubit.dart';
import '../styles/AppStyles.dart';

class BottomNavBar extends StatelessWidget {

  final int index;
  final Function function;
  final GlobalKey navKey;
  final BuildContext mainContext;

  const BottomNavBar(this.index, this.function, this.navKey, this.mainContext, {super.key});

  @override
  Widget build(BuildContext context) {
    const double navItemRadius = 12;
    MainCubit cubit = MainCubit.get(context);
    return BottomNavigationBar(
      key: navKey,
      showSelectedLabels: false,
      currentIndex: index,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: false,
      backgroundColor: Colors.white,
      elevation: 10,
      onTap: (index){ function(index, mainContext); },
      items:  [
        BottomNavigationBarItem(
          label: "Leaderboards",
          icon: ShowCaseView(
            globalKey: cubit.navBarKeys[0],
            title: "Leaderboards",
            description: "List of globally ranked users based on their points",
            child: FaIcon(FontAwesomeIcons.rankingStar, size: navItemRadius*2,
              color: (index==0) ? AppStyles.primaryColor : Colors.black,
            ),
          ),
        ),
        BottomNavigationBarItem(
          label: "Coaches",
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[1],
              title: "Coaches",
              description: "Find and contact coaches near you",
              child: FaIcon(FontAwesomeIcons.userNinja, size: navItemRadius*2,
                color: (index==1) ? AppStyles.primaryColor : Colors.black,)),
        ),
        BottomNavigationBarItem(
          label: "Home",
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[2],
              title: "Home",
              description: "The place that lets you navigate to our training centers and it also lets you to perform your daily exercises",
              child: FaIcon(FontAwesomeIcons.house, size: navItemRadius*2, color: (index==2) ? AppStyles.primaryColor : Colors.black,)),
        ),
        BottomNavigationBarItem(
          label: "Explore",
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[3],
              title: "Explore our plans",
              description: "This is the right place that offers a different plans that maybe suitable for you",
              child: FaIcon(FontAwesomeIcons.dumbbell, size: navItemRadius*2,
                color: (index==3) ? AppStyles.primaryColor : Colors.black,
              )),
        ),
        BottomNavigationBarItem(
          label: "Profile",
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[4],
              title: "Profile",
              description: "Here you can check your overall stats, edit your profile and configure settings and your preferences based on your need",
              child: FaIcon(FontAwesomeIcons.solidUser, size: navItemRadius*2, color: (index==4) ? AppStyles.primaryColor : Colors.black,)),
        ),
      ],
    );
  }
}