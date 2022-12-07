import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class WorkoutItemTitle extends StatelessWidget {
  final String title;
  const WorkoutItemTitle(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,4,20,9),
      child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.blueGrey[900],
              shadows: const [Shadow(color: Color.fromARGB(255, 22, 233, 143), offset: Offset(1, 2))]
          )),
    );
  }
}
