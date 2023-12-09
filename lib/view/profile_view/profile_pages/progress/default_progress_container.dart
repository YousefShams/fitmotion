import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class ProgressContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final BoxShape? shape;
  final Border? border;
  final double? width;
  const ProgressContainer({Key? key,
    required this.child, this.margin= const EdgeInsets.fromLTRB(13, 20, 13, 20),
    this.padding= const EdgeInsets.fromLTRB(15, 40, 15, 40),
    this.shape, this.border, this.width }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: padding,
      margin: margin,
      width: width ?? double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: shape==null ? BorderRadius.circular(20) : null,
        color: Theme.of(context).scaffoldBackgroundColor,
        shape: shape!=null ? shape! : BoxShape.rectangle, border: border,
        boxShadow: [
          BoxShadow(
            color: AppStyles.primaryColorDarker.withOpacity(0.15),
            blurRadius: 20, offset: const Offset(0, 5)
          )
        ]
      ),
      child: child,
    );
  }
}
