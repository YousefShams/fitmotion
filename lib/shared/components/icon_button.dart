import 'package:flutter/material.dart';


class IconButtonWidget extends StatelessWidget {


  final VoidCallback onPressed;
  final double? size ;
  final IconData? icon;



  const IconButtonWidget({super.key,  required this.onPressed, required this.icon,this.size, });

  @override
  Widget build(BuildContext context) {
    return

        Container(
          decoration: BoxDecoration(
          border: Border.all(color: Colors.greenAccent),
          shape: BoxShape.circle,),
          child: IconButton(
          icon:Icon(icon),
          onPressed: onPressed,

          splashRadius: 30,
          color: Colors.greenAccent,
          iconSize: 25,
      ),
        );

  }
}