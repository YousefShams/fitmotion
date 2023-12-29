import 'package:fitmotion/shared/components/default_button.dart';
import 'package:fitmotion/shared/components/page_title.dart';
import 'package:fitmotion/shared/components/page_transition.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:fitmotion/view/rewarded_ad_screen/rewarded_ad_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void showRewardedAdBottomSheet(BuildContext context, VoidCallback onRewarding) {
  const radius = Radius.circular(24);
  showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor:  Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: radius,topRight: radius)),
      builder: (_) {
        return Wrap(
          children: [
            Container(
              width: double.maxFinite,
              padding: const EdgeInsets.fromLTRB(40,15,40,0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const PageTitle(AppStrings.rewardedAdBottomSheetTitle,
                      align: TextAlign.center, topPadding: 0),
                  const SizedBox(height: 5),
                  const Text(AppStrings.rewardedAdBottomSheetSubtitle,
                    textAlign: TextAlign.center,),
                  const SizedBox(height: 25),
                  DefaultButton(text: AppStrings.rewardedAdBottomSheetWatch, expanded: true, icon: Icons.play_circle_fill_rounded,
                    onPressed: (){
                      Navigator.pop(context);
                      Navigator.push(context, PageTransition(RewardedAdScreen(
                          onRewarding: onRewarding)));
                    }
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Divider(color: Colors.grey.shade300, height: 2),
                      Container(
                        alignment: Alignment.center,
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                radius: 0.6,
                                colors: [Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
                                  Theme.of(context).scaffoldBackgroundColor.withOpacity(0.0)],
                              )
                          ),
                          child: const Text("OR", style: TextStyle(color: Colors.grey, fontSize: 17))
                      )
                    ],
                  ),
                  DefaultButton(text: AppStrings.rewardedAdBottomSheetPremium,
                      expanded: true, icon: FontAwesomeIcons.crown,
                      color: Colors.orangeAccent, onPressed: (){
                    Utils.showToastMessage("Coming Soon", isToast: true, isInfo: true);
                  }),
                  const SizedBox(height: 20),
                  Text(AppStrings.rewardedAdBottomSheetPremiumDetails,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        );
      }
  );

}