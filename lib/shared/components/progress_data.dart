import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/app_styles.dart';

class UserLevel extends StatelessWidget{

  final IconData? icon;
  final String text;
  final double level;

  const UserLevel ({super.key,  required this.icon,required this.text, required this.level});

  Color getLevelColor() {
    if(level == 1) {
      return AppStyles.primaryColorDarker;
    }
    else if(level == 2) {
      return AppStyles.primaryColorDark;
    }
    return AppStyles.primaryColor;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white60,
         boxShadow: [BoxShadow(
           color: Colors.grey.withOpacity(0.5),
           spreadRadius: 1,
           blurRadius: 5,
           offset: const Offset(0, 3),
         )],
         // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: double.infinity,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
            children: [

              const Icon(Icons.leaderboard_rounded,
                color: AppStyles.primaryColorDarker,size: 24,),
              const SizedBox(width: 10,),
              Text(text,
              style: const TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 17.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
              ),
              ),
              const Spacer(flex: 3),
              Expanded(
                   flex: 7,
                   child: 
                   ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                       child:  LinearProgressIndicator(
                         value:level/3 ,
                         color: getLevelColor(),
                         backgroundColor: AppStyles.primaryColorDarker.withOpacity(0.25),
                         minHeight: 10
                       )
                   )
              ),
              const SizedBox(width: 5)
            ],
          ),
      ),

    );
  }
}

class TimeSpent extends StatelessWidget{

  final IconData? icon;
  final String text;
  final int duration;


  const TimeSpent ({super.key,  required this.duration,required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white60,
          boxShadow: [BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 3),
          )],
          // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: double.infinity,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.timer_rounded,
                  color:AppStyles.primaryColorDarker,size: 24,),
                const SizedBox(width: 10),
                Text(text,
                  style: const TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 17.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Expanded(
              child: Text(
                "${((duration/60).ceil()/60).toStringAsFixed(1)} hours",
                textAlign: TextAlign.end,
                style: const TextStyle(
                  overflow: TextOverflow.ellipsis,
                  decoration: TextDecoration.none,
                  fontSize: 15.0,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -1
                ),
              ),
            ),
            const SizedBox(width: 10),
          ]
      ),
    ),
    );
  }
  }

class Calories extends StatelessWidget{

  final IconData? icon;
  final String text;
  final int secondsSpent;

  const Calories ({super.key,  required this.secondsSpent,required this.icon,required this.text});


  double getCaloriesFromSeconds() {
    return secondsSpent *0.4;
  }

  @override
  Widget build(BuildContext context) {
    final calories = getCaloriesFromSeconds();
    return Container(
      decoration: BoxDecoration(
          color: Colors.white60,
          boxShadow: [BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 3),
          )],
          // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: double.infinity,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(FontAwesomeIcons.fire,
                    color: AppStyles.primaryColorDarker,size: 24,),
                  const SizedBox(width: 10),
                  Text(text,
                    style: const TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 17.0,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),

              Expanded(
                flex: 2,
                child: Text(
                  (calories>=1000) ? "${calories/1000}k cal" : "${calories.ceil()} cal",
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                    decoration: TextDecoration.none,
                    fontSize: 15.0,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ]
        ),
      ),
    );
  }
}
 