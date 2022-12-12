import 'package:flutter/material.dart';

class AnimatedOpacityTransition extends StatelessWidget {
  final Widget titleWidget;
  final int duration;
  const AnimatedOpacityTransition(this.titleWidget, {Key? key, this.duration = 300}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
        tween: Tween<double>(begin: 0.0, end: 1.0),
        duration: Duration(milliseconds: duration),
        builder: (context, double tweenVal, widget) {
          return AnimatedOpacity(
            opacity: tweenVal.toDouble(),
            duration: Duration(milliseconds: duration),
            child: widget,
          );
        },
        child: titleWidget,
    );
  }
}
