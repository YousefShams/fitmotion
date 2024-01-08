import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_animation.dart';

class PageSubtitle extends StatelessWidget {
  final String subtitle;
  final bool shouldTopPadding;
  final TextAlign? textAlign;
  final double horizontalPadding;
  const PageSubtitle({Key? key, required this.subtitle,
    this.shouldTopPadding = true, this.horizontalPadding = 20, this.textAlign}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultAnimationWidget(
      child: Padding(
        padding: EdgeInsets.fromLTRB(horizontalPadding, (shouldTopPadding) ? 20:0,horizontalPadding,20),
        child: Text(subtitle, textAlign: textAlign,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
