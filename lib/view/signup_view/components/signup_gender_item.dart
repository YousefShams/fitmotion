import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignupGenderItem extends StatelessWidget {
  final String assetPath;
  final String title;
  final double animationValue;
  final int index;
  final ScrollController scrollController;

  const SignupGenderItem({Key? key, required this.assetPath,
    required this.title, this.animationValue=1.0,
    required this.index, required this.scrollController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final p = animationValue * w*0.14;
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 0),
      opacity: max(animationValue, 0.4),
      curve: Curves.easeInOut,
      child: AnimatedScale(
        alignment: (index==0) ? Alignment.centerRight: Alignment.centerLeft,
        scale: max(animationValue, 0.6),
        duration: const Duration(milliseconds: 0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Padding(
            padding: index == 0 ? EdgeInsets.only(left: p) : EdgeInsets.only(right: p),
            child: GestureDetector(
              onTap: () { scrollController.animateTo(scrollController.position.maxScrollExtent*index,
                  duration: const Duration(milliseconds: 250), curve: Curves.easeInOut); },
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  SvgPicture.asset(assetPath, width: w*0.73),
                  const SizedBox(height: 20),
                  Text(title, style: const TextStyle(fontSize: 22,
                      fontWeight: FontWeight.w700)),
                  const Spacer(flex: 10)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
