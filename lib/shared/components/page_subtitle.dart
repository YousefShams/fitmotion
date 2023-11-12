import 'package:flutter/material.dart';

class PageSubtitle extends StatelessWidget {
  final String subtitle;
  const PageSubtitle({Key? key, required this.subtitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(subtitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),),
    );
  }
}
