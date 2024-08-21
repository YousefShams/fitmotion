import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

class ShowCaseView extends StatelessWidget {
  const ShowCaseView(
      {Key? key,
      required this.globalKey,
      required this.title,
      required this.description,
      required this.child,
      this.shapeBorder = const StadiumBorder()})
      : super(key: key);

  final GlobalKey globalKey;
  final String title;
  final String description;
  final Widget child;
  final ShapeBorder shapeBorder;
  @override
  Widget build(BuildContext context) {
    return Showcase(
      key: globalKey,
      title: title,
      targetPadding: const EdgeInsets.all(20),
      description: description,
      targetBorderRadius: BorderRadius.circular(50),
      tooltipPadding: const EdgeInsets.fromLTRB(5,3,5,10),
      targetShapeBorder: shapeBorder,
      child: child
    );
  }
}
