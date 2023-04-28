import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ExerciseListNoPoses extends StatelessWidget {
  final bool isRecommendedList;
  const ExerciseListNoPoses({Key? key, required this.isRecommendedList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.2),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            (isRecommendedList) ?
            "You are done for today.\nTake a rest and comeback tomorrow!"
            : "No exercises for this plan, check back later.",
            style: AppStyles.infoMessageStyle(size: 22),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
