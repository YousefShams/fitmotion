import 'package:flutter/material.dart';

class RestTitle extends StatelessWidget {
  final bool isFirstPose;
  const RestTitle({Key? key, required this.isFirstPose}) : super(key: key);

  String getTitle() {
    if(isFirstPose) return "Ready to go";
    return "Take a rest";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Text(
        getTitle(),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white),
      ),
    );
  }
}
