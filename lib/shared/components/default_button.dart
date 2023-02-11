import 'package:flutter/material.dart';

import '../styles/AppStyles.dart';

class DefaultButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final double size ;
  final double elevation;
  final bool expanded;

  const DefaultButton({required this.text, required this.onPressed, this.size = 15,
    this.elevation =0, this.expanded= false, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: AppStyles.primaryColorDarker,
      textColor: Colors.white,
      splashColor: Colors.blue,
      elevation: elevation,
      child: Container(
        padding: EdgeInsets.all(size/2),
        width: (expanded) ? double.infinity : null,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w700
          ),
        ),
      ),
    );
  }
}