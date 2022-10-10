// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:onboarding/Onboard/Controller/cubit.dart';
import 'package:onboarding/shared/constants/AppConsts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../OnboardItem.dart';

Widget PagesContainer(controller, length) => Expanded(
      child: PageView.builder(
        itemBuilder: (context, index) => OnboardItem(index: index),
        itemCount: length,
        controller: controller,
      ),
    );

Widget onBoardImage(index) => ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.file(AppConsts.onBoard[index].image),
    );

Widget onBoardCaption(context, index) => Text(AppConsts.onBoard[index].caption,
    style: AppStyles.onboardCaption(context));

Widget onBoardTitle(context, index) => Text(AppConsts.onBoard[index].title,
    style: AppStyles.onboardTitle(context));

Widget NextPageButton(controller, OnboardCubit cubit) => FloatingActionButton(
    onPressed: () {
      controller.nextPage(
          duration: const Duration(seconds: 1), curve: Curves.easeInOut);
      cubit.increment();
    },
    child: Text(
      cubit.counter.toString(),
      style: AppStyles.onboardButton(),
    ) //Icon(Icons.arrow_forward_ios_rounded),
    );

Widget PageIndicator(controller, length) => SmoothPageIndicator(
    effect: const ExpandingDotsEffect(), controller: controller, count: length);
