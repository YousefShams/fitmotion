import 'package:flutter/material.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/view/explore_view/components/explore_button.dart';
import 'package:onboarding/view/explore_view/components/explore_subtitle.dart';
import 'components/explore_title.dart';


class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = [const Color(0xFFF5BEA0),const Color(0xFF9F7DFD),const Color(0xFFA7F5A0),const Color(0xFFF5A0F1),Colors.lightBlue];
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExploreTitle(),
          const ExploreSubtitle(subtitle: "Daily Programs"),
          ExploreButton(color: colors[0], title: AppStrings.exploreMorningTitle, subtitle: AppStrings.exploreMorningSubtitle,
              category: ActivityCategory.morning, imgPath: AssetsData.morningExercises),
          ExploreButton(color: colors[1], title: AppStrings.exploreBedtimeTitle, subtitle: AppStrings.exploreBedtimeSubtitle,
              category: ActivityCategory.night, imgPath: AssetsData.bedtimeExercises),
          const ExploreSubtitle(subtitle: "Plans"),
          ExploreButton(color: colors[2], title: AppStrings.exploreUpperBodyTitle, subtitle: AppStrings.exploreUpperBodySubtitle,
              category: ActivityCategory.upperBody, imgPath: AssetsData.upperExercises),
          ExploreButton(color: colors[3], title: AppStrings.exploreLowerBodyTitle, subtitle: AppStrings.exploreLowerBodySubtitle,
              category: ActivityCategory.lowerBody, imgPath: AssetsData.lowerExercises),
          ExploreButton(color: colors[4], title: AppStrings.exploreFullBodyTitle, subtitle: AppStrings.exploreFullBodySubtitle,
              category: ActivityCategory.fullBody, imgPath: AssetsData.fullBodyExercises),
          const SizedBox(height: 100)
        ],
      ),
    );
  }
}
