import 'package:flutter/material.dart';

class WorkoutItemTitle extends StatelessWidget {
  final String title;
  const WorkoutItemTitle(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:15, bottom: 8.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    );
  }
}
