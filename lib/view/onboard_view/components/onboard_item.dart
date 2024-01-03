import 'package:flutter/material.dart';

import 'onboard_caption.dart';
import 'onboard_image.dart';
import 'onboard_title.dart';

class OnboardItem extends StatelessWidget {
  final int index;
  final dynamic cubit;
  const OnboardItem({Key? key, required this.index, required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(child: SizedBox()),
            OnBoardImage(index, cubit),
            const Spacer(),
            OnBoardTitle(context, index, cubit),
            const SizedBox(height: 15),
            OnBoardCaption(context, index, cubit),
            const Expanded(child: SizedBox()),
          ]
      ),
    );
  }
}