import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DefaultButton2 extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final double size ;
  final double elevation;
  final double? radius;
  final IconData? icon;


  const DefaultButton2({required this.text, required this.onPressed, this.icon,this.size=15, this.radius,this.elevation =0, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: Colors.greenAccent,
      textColor: Colors.white,
      splashColor: Colors.blue,
      elevation: elevation,
      child: Padding(
        padding: EdgeInsets.all(size/2),
        child: Text(
          text,
          style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w700
          ),
        ),
      ),
    );
  }
}