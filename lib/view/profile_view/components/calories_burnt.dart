import 'package:flutter/material.dart';


class CaloriesBurnt extends StatelessWidget {
  const CaloriesBurnt({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children:const[
          Text('Calories burnt',
            textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              )
          ),
          SizedBox(width: 30,),
          Text('15 cal',
            textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              )
          )
        ]);
  }
}
