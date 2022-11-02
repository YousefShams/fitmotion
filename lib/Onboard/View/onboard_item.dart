// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:onboarding/onboard/view/components/onboard_components.dart';
import 'dart:core';

class OnboardItem extends StatelessWidget {
  final int index;
  final dynamic cubit;
  const OnboardItem({Key? key, required this.index, required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(child: SizedBox()),
          onBoardImage(index, cubit),
          const SizedBox(height: 30),
          onBoardTitle(context, index),
          const SizedBox(height: 15),
          onBoardCaption(context, index),
          const Expanded(child: SizedBox()),
        ]);
  }
}
