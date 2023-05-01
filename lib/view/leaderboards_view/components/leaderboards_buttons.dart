import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LeaderboardsButtons extends StatelessWidget {
  final String text;
  final Color? textColor;
  final VoidCallback onPressed;
  final double size;
  final double elevation;
  final bool expanded;
  final IconData? icon;
  final Color? color;

  const LeaderboardsButtons({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.color,
    required this.textColor,
    this.size = 15,
    this.elevation = 0,
    this.expanded = false,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      color:color,
      textColor:textColor,

      elevation: elevation,
      child: Container(
        padding: EdgeInsets.all(size / 2),
        width: (expanded) ? double.infinity : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: size / 1.1,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}