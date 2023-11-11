import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatelessWidget {
  final PageController controller;
  final int length;

  const PageIndicator(this.controller,this.length,{Key? key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      effect: const ExpandingDotsEffect( activeDotColor: AppStyles.primaryColor),
      controller: controller, count: length,
    );
  }
}