// ignore_for_file: non_constant_identifier_names
import 'dart:math';
import 'package:fitmotion/shared/components/rewarded_ad_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/shared/components/show_case_widget.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import '../../../shared/components/page_title.dart';
import '../../../shared/routes/app_routes.dart';
import '../../../shared/services/utils.dart';

class HomeTitle extends StatelessWidget {
  final String userName;
  final BuildContext context;

  const HomeTitle(this.userName, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20,bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          PageTitle("${AppStrings.homeGreeting[Random().nextInt(AppStrings.homeGreeting.length)]},"),
          const SizedBox(width: 3),
          Text(Utils.capitalizeText(userName, getFirst: true),
            style: AppStyles.titleStyle(color: AppStyles.primaryColorDarker),)
        ],
      ),
    );
  }
}

class HomeBigButton extends StatelessWidget {

  final Color color;
  final double x;
  final String text;
  final dynamic image;
  final bool textStart;
  final double height;
  final Color? shadow;
  final VoidCallback onPressed;


  const HomeBigButton({required this.color, required this.x,
    required this.text, required this.image, required this.textStart,
    required this.height, required this.shadow, required this.onPressed,super.key});

  @override
  Widget build(BuildContext context) {
    double imageHeight = height * (22.5/100);
    double screenWidth = MediaQuery.of(context).size.width;
    return MaterialButton(
        onPressed: onPressed,
        padding: const EdgeInsets.fromLTRB(20,0,20,0),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)
        ),
        child: Stack(
            alignment: Alignment(x,1),
            children: [
              Container(
                height: imageHeight-32,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppStyles.boxShadow(color:shadow),
                ),
                child: Row(
                  mainAxisAlignment: (textStart) ? MainAxisAlignment.start : MainAxisAlignment.end,
                  children: [
                    Text(
                      text,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: screenWidth * (64/1000),
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                image, height: imageHeight,
              ),
            ]
        )
    );
  }
}

class HomeContinue extends StatelessWidget {
  final double height;
  final int prevPosesLen;
  final GlobalKey globalKey;
  const HomeContinue({Key? key, required this.height, required this.prevPosesLen, required this.globalKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShowCaseView(
      globalKey: globalKey,
      title: "Start Your Journey",
      description: AppStrings.homeStartJourneyShowcase,
      child: DefaultAnimationWidget(
        offsetStartX: 45 * 2,
        translationMs: 1000,
        child: HomeBigButton(
            color: const Color.fromARGB(255, 205, 99, 169),
            x: -0.8,
            text: (prevPosesLen == 0) ? AppStrings.homeStartJourney : AppStrings.homeContinueJourney,
            image: AssetsData.homeContinueImage,
            textStart: false,
            height: height,
            shadow: Colors.pink[600],
            onPressed: (){
              showRewardedAdBottomSheet(context, () {
                Navigator.pushReplacementNamed(context, AppRoutes.continueJourneyRoute);
              });
            }
        ),
      ),
    );
  }
}

class HomeTraining extends StatelessWidget {
  final double height;
  final VoidCallback changeEvent;
  final GlobalKey globalKey;

  const HomeTraining(this.height, this.changeEvent,  {Key? key, required this.globalKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShowCaseView(
        globalKey: globalKey,
        title: "Training Center",
        description: AppStrings.homeTrainingShowcase,
        child: DefaultAnimationWidget(
          offsetStartX: -45*3,
          translationMs: 1000,
          child: HomeBigButton(
              color: const Color.fromARGB(255, 99, 205, 129),
              x: 1.0,
              text: AppStrings.homeTraining,
              image: AssetsData.homeTrainingImage,
              textStart: true,
              height: height,
              shadow: Colors.green[600],
              onPressed: changeEvent
          ),
        )
    );
  }
}

class HomePractice extends StatelessWidget {
  final double height;
  final VoidCallback changeEvent;
  final GlobalKey globalKey;

  const HomePractice(this.height, this.changeEvent, {Key? key, required this.globalKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShowCaseView(
        globalKey: globalKey,
        title: "Practice Area",
        description: AppStrings.homePracticeShowcase,
        child: DefaultAnimationWidget(
          offsetStartX: 45*4,
          translationMs: 1000,
          child: HomeBigButton(
              color: const Color.fromARGB(255, 97, 157, 200),
              x: -0.8,
              text: AppStrings.homePractice,
              image: AssetsData.homeFitnessImage,
              textStart: false,
              height: height,
              shadow: Colors.blue[800],
              onPressed: changeEvent
          ),
        )
    );
  }
}

