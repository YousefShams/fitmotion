import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class caloriesBurnt extends StatelessWidget {
  const caloriesBurnt({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,

        children:[
          Text('Calories burnt',
            textAlign: TextAlign.start,
            style: AppStyles.text(context),
          ),
         const SizedBox(width: 30,),
          Text('15 cal',
            textAlign: TextAlign.start,
            style: AppStyles.text(context),
          )
        ]);
  }
}
