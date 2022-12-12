import 'package:flutter/material.dart';

class SlidePageTransition extends PageRouteBuilder {
  final Widget page;

  SlidePageTransition(this.page) : super(
    transitionDuration: const Duration(milliseconds: 1500),
    reverseTransitionDuration: const Duration(milliseconds: 1500),
    pageBuilder: (context, animation, animationTwo) => page,
    transitionsBuilder: (context, animation, animationTwo, child) {
      final tween = Tween(begin: const Offset(1, 0), end: const Offset(0, 0));
      final animCurve = CurvedAnimation(parent: animation,curve: Curves.linearToEaseOut);
      return SlideTransition(
        position: tween.animate(animCurve),
        child: page,
      );
    },

  );

}