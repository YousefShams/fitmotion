import 'package:flutter/material.dart';

class WorkoutItemImage extends StatelessWidget {
  final String path;
  const WorkoutItemImage(this.path,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Image.asset(path, isAntiAlias: true,),
      ),
    );

  }
}
