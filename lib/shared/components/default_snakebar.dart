import 'package:flutter/material.dart';

import '../../main.dart';

void showDefaultSnackBar(String text, Color color, bool long) {
   final borderRadius = BorderRadius.circular(15);
   ScaffoldMessenger.of(navigatorKey.currentState!.context).showSnackBar(
       SnackBar(
         duration: Duration(milliseconds: long ? 5000 : 1000),
         behavior: SnackBarBehavior.floating,
         backgroundColor: color,
         shape: RoundedRectangleBorder(borderRadius: borderRadius),
         content: Container(
           decoration: BoxDecoration(borderRadius: borderRadius),
           child: Text(text, style: Theme.of(navigatorKey.currentState!.context).textTheme.titleMedium
               ?.copyWith(color: Colors.white, fontSize: 13.5), textAlign: TextAlign.center),
         )
       )
   );
}