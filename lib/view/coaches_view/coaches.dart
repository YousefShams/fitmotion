import 'package:flutter/material.dart';
import 'package:onboarding/view/coaches_view/components/coaches_items.dart';
import 'package:onboarding/view/coaches_view/components/coaches_top.dart';
import '../../shared/components/page_title.dart';
import '../../shared/components/search_bar.dart';
import '../../shared/constants/app_strings.dart';
import 'components/coaches_body.dart';


class CoachesScreen extends StatelessWidget {
  const CoachesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return CoachesBody(
      builder: (cubit) =>
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CoachesTop(
                  title: const PageTitle(AppStrings.findCoachesTitle),
                  searchBar: DefaultSearchBar(cubit.searchChangeEvent)
              ),
              CoachesItems(coaches: cubit.viewCoaches),
            ],
          ),
    );
  }

}