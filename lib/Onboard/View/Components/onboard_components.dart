// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:onboarding/onboard/controller/cubit.dart';
import '../onboard_item.dart';


Widget PagesContainer(controller, length, OnboardCubit cubit) => Expanded(
      child: PageView.builder(
        itemBuilder: (context, index) => OnboardItem(index: index),
        itemCount: length,
        controller: controller,
        onPageChanged: (i){
          cubit.pageChangeEvent(i);
        },
      ),
    );

Widget onBoardImage(index) => Lottie.asset(
  AppConsts.onBoard[index]["image"].toString(),
  frameRate: FrameRate(60),
  fit: BoxFit.cover,
);

Widget onBoardCaption(context, index) => Text(
    AppConsts.onBoard[index]["caption"].toString(),
    style: AppStyles.onboardCaptionStyle(context)
  );

Widget onBoardTitle(context, index) => Text(
    AppConsts.onBoard[index]["title"].toString(),
    style: AppStyles.onboardTitleStyle(context)
  );

Widget RightButton(PageController controller, OnboardCubit cubit, context) {

  return FloatingActionButton(
    backgroundColor: AppStyles.primaryColorDarker,
    splashColor: Colors.cyan,
    heroTag: "right",
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
    onPressed: () {
        cubit.rightButtonEvent(controller, context);
    },

    child: Text(
      cubit.rightButtonText,
      textScaleFactor: 0.9,
      style: AppStyles.textButtonStyle(),
    ) 
  );

}

Widget LeftButton(PageController controller, OnboardCubit cubit, context) => FloatingActionButton(
    backgroundColor: AppStyles.primaryColorDarker,
    splashColor: Colors.cyan,
    heroTag: "left",
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () {
          cubit.leftButtonEvent(controller, context);
        },

    child: Text(
      cubit.leftButtonText,
      textScaleFactor: 0.9,
      style: AppStyles.textButtonStyle(),
    ) //,
    );

Widget PageIndicator(controller, length) => SmoothPageIndicator(
    effect: const ExpandingDotsEffect( activeDotColor: AppStyles.primaryColor),
    controller: controller, count: length,
  );

Widget OnboardBottom({pageController, pagesLength, cubit, context}) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      LeftButton(pageController, cubit, context),
      PageIndicator(pageController, pagesLength),
      RightButton(pageController, cubit, context)
    ],
  );
}
