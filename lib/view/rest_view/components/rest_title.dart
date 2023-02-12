import 'package:flutter/material.dart';

class RestTitle extends StatelessWidget {
  const RestTitle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 10.0),
      child: Text(
        "Rest",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white),
      ),
    );
  }
}
