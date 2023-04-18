import 'package:flutter/material.dart';

class ExploreButtonText extends StatelessWidget {
  final String title;
  final String subtitle;
  const ExploreButtonText({Key? key, required this.title, required this.subtitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 15),
        Text(subtitle, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300, color: Colors.blueGrey[300])),
      ],
    );
  }
}
