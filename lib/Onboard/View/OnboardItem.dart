// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:onboarding/Onboard/View/Components/onboard_components.dart';
import 'dart:core';

class OnboardItem extends StatelessWidget {
  final int index;
  const OnboardItem({Key? key, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //const Expanded(child: SizedBox()),
          onBoardImage(index),
          const SizedBox(
            height: 30,
          ),
          onBoardTitle(context, index),
          const SizedBox(
            height: 30,
          ),
          onBoardCaption(context, index),
        ]);
  }
}
