import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view/signup_view/components/signup_gender_item.dart';

class SignupGender extends StatelessWidget {

  final String currentGender;
  final Function changeEvent;
  final ScrollController scrollController;
  final double genderOffset;
  final Function(bool isTapDown) onScrollTap;
  final bool isScrollEnd;

  const SignupGender(this.currentGender, this.changeEvent,
      {super.key, required this.scrollController,
        required this.genderOffset, required this.onScrollTap,
        required this.isScrollEnd});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const PageTitle("What's your gender?", align: TextAlign.center,),
          const Text("Let us know you better", textAlign: TextAlign.center),
          const SizedBox(height: 40),
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if(notification is ScrollStartNotification) {
                onScrollTap(true);
              } else if (notification is ScrollEndNotification) {
                onScrollTap(false);
              }
              return true;
            },
            child: Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SignupGenderItem(
                      assetPath: AssetsData.signupMaleImage, title: 'Male',
                      animationValue: 1-genderOffset, index: 0,
                      scrollController : scrollController,
                    ),
                    SignupGenderItem(
                      assetPath: AssetsData.signupFemaleImage,
                      title: 'Female', animationValue: genderOffset, index: 1,
                      scrollController : scrollController,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
