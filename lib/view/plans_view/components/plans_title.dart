import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/wavy_title.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class PlansTitle extends StatelessWidget {
  final Function refresh;
  const PlansTitle({Key? key, required this.refresh}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 0),
        child: WavyTitle(
          title: AppStrings.challenges,
          action: Padding(
            padding: const EdgeInsetsDirectional.only(end: 20, top: 10),
            child: FloatingActionButton(
              mini: true,
              backgroundColor: AppStyles.primaryColorDark,
              child: const Icon(Icons.group_rounded),
              onPressed: () { Navigator.pushNamed(context,
                  AppRoutes.communityPlansRoute).then((value) => refresh()); },
            ),
          ),
        )
    );
  }
}
