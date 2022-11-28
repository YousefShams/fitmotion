import 'package:flutter/material.dart';

class FadeSlideTransition extends PageRouteBuilder {
  final Widget page;

  FadeSlideTransition(this.page) : super(
    transitionDuration: const Duration(seconds: 1),
    reverseTransitionDuration: const Duration(seconds: 1),
    pageBuilder: (context, animation, animationTwo) => page,
    transitionsBuilder: (context, animation, animationTwo, child) {
      final tween = Tween(begin: const Offset(1, 0), end: const Offset(0, 0));
      final animCurve = CurvedAnimation(parent: animation,curve: Curves.linearToEaseOut);
      return FadeTransition(
          opacity: animCurve,
          child: SlideTransition(
            position: tween.animate(animCurve),
            child: page,
          ));
    },

  );

}