import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fitmotion/shared/components/show_case_widget.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import '../../view_model/main_view_model/main_cubit.dart';
import '../styles/app_styles.dart';

class BottomNavBar extends StatelessWidget {

  final int index;
  final Function function;
  final GlobalKey navKey;
  final BuildContext mainContext;

  const BottomNavBar(this.index, this.function, this.navKey,
      this.mainContext, {super.key});

  @override
  Widget build(BuildContext context) {
    const double navItemRadius = 20;
    MainCubit cubit = MainCubit.get(context);
    return BottomNavigationBar(
      key: navKey,
      showSelectedLabels: false,
      currentIndex: index,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: false,
      elevation: 20,
      selectedIconTheme: const IconThemeData(color: AppStyles.primaryColorDim),
      unselectedIconTheme: IconThemeData(color: Theme.of(context).textTheme.titleLarge?.color),
      onTap: (index){ function(index, mainContext); },
      items:  [
        BottomNavigationBarItem(
          label: AppStrings.leaderboardsTitle,
          icon: ShowCaseView(
            globalKey: cubit.navBarKeys[0],
            title: AppStrings.leaderboardsTitle,
            description: AppStrings.leaderboardsDescription,
            child: const FaIcon(FontAwesomeIcons.rankingStar, size: navItemRadius),
          ),
        ),
        BottomNavigationBarItem(
          label: AppStrings.plansTitle,
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[1],
              title: AppStrings.plansTitle,
              description: AppStrings.plansDescription,
              child: const FaIcon(FontAwesomeIcons.fire, size: navItemRadius)
          ),
        ),

        BottomNavigationBarItem(
          label: AppStrings.homeTitle,
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[2],
              title: AppStrings.homeTitle,
              description: AppStrings.homeDescription,
              child: const FaIcon(FontAwesomeIcons.house, size: navItemRadius)
          ),
        ),

        BottomNavigationBarItem(
          label: AppStrings.exploreTitle,
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[3],
              title: AppStrings.exploreTitle,
              description: AppStrings.exploreDescription,
              child: const FaIcon(FontAwesomeIcons.dumbbell, size: navItemRadius)
          ),
        ),
        BottomNavigationBarItem(
          label: AppStrings.profileTitle,
          icon: ShowCaseView(
              globalKey: cubit.navBarKeys[4],
              title: AppStrings.profileTitle,
              description: AppStrings.profileDescription,
              child: const FaIcon(FontAwesomeIcons.solidUser, size: navItemRadius)
          ),
        ),

      ],
    );
  }
}