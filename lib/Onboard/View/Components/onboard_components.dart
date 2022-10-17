// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:onboarding/onboard/controller/cubit.dart';
import '../onboard_item.dart';


Widget PagesContainer(controller, length) => Expanded(
      child: PageView.builder(
        itemBuilder: (context, index) => OnboardItem(index: index),
        itemCount: length,
        controller: controller,
      ),
    );

Widget onBoardImage(index) => Lottie.file(
  (AppConsts.onBoard[index].image),
  frameRate: FrameRate(50),
  fit: BoxFit.cover,
);

Widget onBoardCaption(context, index) => Text(
    AppConsts.onBoard[index].caption,
    style: AppStyles.onboardCaption(context)
  );

Widget onBoardTitle(context, index) => Text(
    AppConsts.onBoard[index].title,
    style: AppStyles.onboardTitle(context)
  );

Widget RightButton(PageController controller, OnboardCubit cubit, context) {

  return FloatingActionButton(
    splashColor: Colors.cyan,
    heroTag: "right",
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
    onPressed: () {
        cubit.rightButtonEvent(controller, context);
    },

    child: Text(
      cubit.rightButtonText,
      style: AppStyles.textButton(),
    ) 
  );

}

Widget LeftButton(PageController controller, OnboardCubit cubit, context) => FloatingActionButton(
    splashColor: Colors.cyan,
    heroTag: "left",
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () {
          cubit.leftButtonEvent(controller, context);
        },

    child: Text(
      cubit.leftButtonText,
      style: AppStyles.textButton(),
    ) //,
    );

Widget PageIndicator(controller, length) => SmoothPageIndicator(
    effect: ExpandingDotsEffect( activeDotColor: AppStyles.primaryColor), 
    controller: controller, count: length,
  );

Widget OnboardBottom({pageController, pageslength, cubit, context}) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      LeftButton(pageController, cubit, context),
      PageIndicator(pageController, pageslength),
      RightButton(pageController, cubit, context)
    ],
  );
}
