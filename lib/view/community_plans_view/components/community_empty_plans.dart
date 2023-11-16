import 'package:flutter/material.dart';

import '../../../shared/constants/app_strings.dart';

class CommunityEmptyPlans extends StatelessWidget {
  const CommunityEmptyPlans({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(30.0),
        child: Padding(
          padding: EdgeInsets.only(bottom: 70.0),
          child: Text(
            AppStrings.noPlans,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w700,
              color: Colors.blueGrey
            )
          ),
        ),
      ),
    );
  }
}
