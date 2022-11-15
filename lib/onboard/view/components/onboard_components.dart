// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/onboard/controller/cubit.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../onboard_item.dart';

class PagesContainer extends StatelessWidget {
  final PageController controller;
  final int length;
  final OnboardCubit cubit;

  const PagesContainer(this.controller, this.length, this.cubit, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => OnboardItem(index: index, cubit: cubit),
        itemCount: length,
        controller: controller,
        onPageChanged: (i){
          cubit.pageChangeEvent(i);
        },
      ),
    );
  }
}

class OnBoardImage extends StatelessWidget {
  final int index;
  final OnboardCubit cubit;
  const OnBoardImage(this.index, this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
        children:  [
          Align(
            alignment: Alignment.center,
            child: Lottie.asset(
                AppConsts.onBoard[index]["image"].toString(),
                frameRate: FrameRate(45),
                fit: BoxFit.cover,
                onLoaded: (_) {
                  cubit.animationOnLoadedEvent(index);
                },
                height: 280
            ),
          ),
          AnimatedOpacity(
            opacity: cubit.currentOpacity[index],
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            child: Container(
              color: Colors.white,
              height: 280,
            ),
          ),
        ]

    );
  }
}

class OnBoardCaption extends StatelessWidget {
  final int index;
  final BuildContext context;

  const OnBoardCaption(this.context, this.index, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
        AppConsts.onBoard[index]["caption"].toString(),
        style: AppStyles.onboardCaptionStyle(context)
    );
  }
}

class OnBoardTitle extends StatelessWidget {
  final int index;
  final BuildContext context;

  const OnBoardTitle(this.context, this.index, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
        AppConsts.onBoard[index]["title"].toString(),
        style: AppStyles.onboardTitleStyle(context)
    );
  }
}

class RightButton extends StatelessWidget {
  final PageController controller;
  final OnboardCubit cubit;
  final BuildContext context;

  const RightButton(this.controller, this.cubit, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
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
}

class LeftButton extends StatelessWidget {
  final PageController controller;
  final OnboardCubit cubit;
  final BuildContext context;

  const LeftButton(this.controller, this.cubit, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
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
  }
}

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

class OnboardBottom extends StatelessWidget {
  final PageController pageController;
  final int pagesLength;
  final OnboardCubit cubit;
  final BuildContext context;

  const OnboardBottom({required this.pageController, required this.pagesLength,
    required this.cubit, required this.context, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
}

