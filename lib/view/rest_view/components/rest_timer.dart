import 'package:flutter/material.dart';

import '../../../shared/services/utils.dart';

class RestTimer extends StatelessWidget {
  final int restCounter;
  const RestTimer({Key? key, required this.restCounter}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Text(
        Utils.formatSeconds(restCounter),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.white),
      ),
    );
  }
}
