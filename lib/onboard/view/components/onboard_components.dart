// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../shared/components/app_components.dart';
import '../../controller/cubit.dart';
import '../../controller/onboard_states.dart';
import '../onboard_item.dart';


Widget ScreenContainer(cubit, pageController, context) {
  return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PagesContainer(pageController, AppConsts.onBoard.length, cubit),
            OnboardBottom(cubit: cubit, pagesLength: 3, pageController: pageController, context : context),
          ],
        ),
      )
  );
}

Widget ProviderConsumer (screenContainer) {

  return BlocProvider(
      create: (context) => OnboardCubit()..initDatabase(),
      child: BlocConsumer<OnboardCubit, OnboardStates>(

          listener: (context, state) {},
          builder: (context, state) {

            var cubit = OnboardCubit.get(context);
            var pageController = PageController(initialPage: cubit.counter - 1);

            if (state is! DatabaseLoadingState) {
              return screenContainer(cubit,pageController, context);
            }

            else {
              return AppComponents.LoadingScreen();
            }
          }));
}

Widget PagesContainer(controller, length, OnboardCubit cubit) => Expanded(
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

Widget onBoardImage(index, cubit) {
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


