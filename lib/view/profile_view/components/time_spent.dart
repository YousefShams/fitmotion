import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class TimeSpent extends StatelessWidget {
  const TimeSpent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children:[
        Text('Time Spent',
        textAlign: TextAlign.start,
        style: AppStyles.text(context),
        ),
          const SizedBox(width: 30,),
          Text('100 min/day',
            textAlign: TextAlign.start,
        style: AppStyles.text(context),
      )
    ]);
  }
}
