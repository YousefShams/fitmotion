import 'package:flutter/material.dart';

class UserLevel extends StatelessWidget{

  final IconData? icon;
  final String text;

  const UserLevel ({super.key,  required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white60,
         boxShadow: [BoxShadow(
           color: Colors.grey.withOpacity(0.5),
           spreadRadius: 1,
           blurRadius: 1,
           offset: const Offset(0, 3),
         )],
         // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: 400,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
            children: [

              Icon(icon,color: Colors.greenAccent,size: 26,),
              const SizedBox(width: 10,),
              Text(text,
              style: const TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 20.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(width:58),
              Expanded(
                   flex:5,
                   child: 
                   ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                       child: const LinearProgressIndicator(value: 0.8,color: Colors.greenAccent,backgroundColor: Colors.black12,minHeight: 8,)
                   )
              ),
            ],
          ),
      ),

    );
  }
}

class TimeSpent extends StatelessWidget{

  final IconData? icon;
  final String text;
  final String duration;

  const TimeSpent ({super.key,  required this.duration,required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white60,
          boxShadow: [BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 3),
          )],
          // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: 400,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [

            Icon(icon,color: Colors.greenAccent,size: 26,),
            const SizedBox(width: 10,),
            Text(text,
              style: const TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 20.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(width:55),
            Text(duration,  style: const TextStyle(
                decoration: TextDecoration.none,
                fontSize: 15.0,
                color: Colors.black,
                fontWeight: FontWeight.w500,
            ),),
    ]
      ),
    ),
    );
  }
  }

class Calories extends StatelessWidget{

  final IconData? icon;
  final String text;
  final String calories;

  const Calories ({super.key,  required this.calories,required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white60,
          boxShadow: [BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 3),
          )],
          // color: Colors.yellow[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:Colors.grey.withOpacity(0.5),
            //width: 0.,

          )
      ),
      width: 400,
      height: 50,
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
            children: [

              Icon(icon,color: Colors.greenAccent,size: 26,),
              const SizedBox(width: 10,),
              Text(text,
                style: const TextStyle(
                    decoration: TextDecoration.none,
                    fontSize: 20.0,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(width:55),
              Text(calories,  style: const TextStyle(
                decoration: TextDecoration.none,
                fontSize: 15.0,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),),
            ]
        ),
      ),
    );
  }
}
 