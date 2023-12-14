import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:flutter/material.dart';

class WorkoutItemTitle extends StatelessWidget {
  final String title;
  const WorkoutItemTitle(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  const EdgeInsets.fromLTRB(30,20,30,9),
      child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: TextStyle(
            fontSize: 24+ MediaQuery.of(context).viewInsets.bottom,
            fontWeight: FontWeight.w700,
            color: Colors.blueGrey[900],
            shadows: const [Shadow(color: AppStyles.workoutTitleColor, offset: Offset(1, 2))]
          )),
    );
  }
}
