import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/components/search_bar.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/shared/components/wave_shape.dart';

class WorkoutTitleAndSearch extends StatelessWidget {
  const WorkoutTitleAndSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int x ()=> 1;
    return WavyConatiner(
        child: Container(
      color: AppStyles.navBarColor,
      width: double.infinity,
      height: 155,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageTitle("Exercises", topPadding: 10,),
          SearchBar(x)
        ],
      ),

    )
    );
  }
}


