import 'package:flutter/material.dart';

import '../styles/AppStyles.dart';

class DefaultButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final double size ;
  final double elevation;
  final bool expanded;
  final IconData? icon;
  final Color? color;
  const DefaultButton({required this.text, required this.onPressed, this.size = 15,
    this.elevation =0, this.color = AppStyles.primaryColorDarker, this.expanded= false, this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: color,
      textColor: Colors.white,
      splashColor: Colors.blue,
      elevation: elevation,
      child: Container(
        padding: EdgeInsets.all(size/2),
        width: (expanded) ? double.infinity : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: size/1.1,
                  fontWeight: FontWeight.w700
              ),
            ),
            (icon != null) ? const SizedBox(width: 15) : const SizedBox.shrink(),

            (icon != null) ? Icon(icon, color: Colors.white,) : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}