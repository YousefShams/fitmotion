import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_animation.dart';

class PageSubtitle extends StatelessWidget {
  final String subtitle;
  final bool shouldTopPadding;
  final TextAlign? textAlign;
  const PageSubtitle({Key? key, required this.subtitle,
    this.shouldTopPadding = true, this.textAlign}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultAnimationWidget(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, (shouldTopPadding) ? 20:0,20,20),
        child: Text(subtitle, textAlign: textAlign,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
