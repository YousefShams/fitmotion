import 'package:flutter/material.dart';

class PageSubtitle extends StatelessWidget {
  final String subtitle;
  final bool shouldTopPadding;

  const PageSubtitle({Key? key, required this.subtitle,
    this.shouldTopPadding = true}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, (shouldTopPadding) ? 20:0,20,20),
      child: Text(subtitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),),
    );
  }
}
