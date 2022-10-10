// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/onboard/Controller/cubit.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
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

Widget NextButton(controller, OnboardCubit cubit) {

  String text = (cubit.counter == 3) ? "Done" :  cubit.counter.toString();

  return FloatingActionButton(
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
    onPressed: () {
      if(cubit.counter< AppConsts.onBoard.length) {
        controller.nextPage(duration: const Duration(seconds: 1), curve: Curves.easeInOut);
        cubit.increment();
      }
      else {
        //Navigate to home
      }
    },

    child: Text(
      text,
      style: (cubit.counter == 3)? AppStyles.onboardSkipButton() :AppStyles.onboardButton(),
    ) 
  );

}

Widget SkipButton(PageController controller, OnboardCubit cubit) => FloatingActionButton(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () {
          controller.jumpToPage(AppConsts.onBoard.length - 1);
          cubit.onBoardSkip();
        },
        child: Text(
          "Skip",
          style: AppStyles.onboardSkipButton(),
        ) //Icon(Icons.arrow_forward_ios_rounded),
    );

Widget PageIndicator(controller, length) => SmoothPageIndicator(
    effect: ExpandingDotsEffect( activeDotColor: AppStyles.primaryColor), 
    controller: controller, count: length,
  );

Widget OnboardBottom({pageController, pageslength, cubit}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SkipButton(pageController, cubit),
      PageIndicator(pageController, pageslength),
      NextButton(pageController, cubit)
    ],
  );
}
