import 'package:flutter/material.dart';
import '../../../view_model/onboard_view_model/onboard_cubit.dart';
import '../components/page_indicator.dart';
import '../components/right_button.dart';
import 'left_button.dart';


class OnboardBottom extends StatelessWidget {
  final PageController pageController;
  final int pagesLength;
  final OnboardCubit cubit;
  final BuildContext context;

  const OnboardBottom({required this.pageController, required this.pagesLength,
    required this.cubit, required this.context, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          LeftButton(pageController, cubit, context),
          PageIndicator(pageController, pagesLength),
          RightButton(pageController, cubit, context)
        ],
      ),
    );
  }
}