import 'package:flutter/material.dart';
import 'package:onboarding/main.dart';
import 'package:onboarding/model/exercise_tracker.dart';
import 'package:onboarding/shared/components/default_animation.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class HomeWeekGoal extends StatelessWidget {
  final DateTime weekStartDate;
  final List<ExerciseTracker> weeklyTrackers;
  final int weekGoalNumber;
  final Function updateWeekGoal;
  const HomeWeekGoal({Key? key, required this.weeklyTrackers,
    required this.weekStartDate, required this.weekGoalNumber,
    required this.updateWeekGoal}) : super(key: key);

  void navigateToSetWeekGoal(context) {
    navigatorKey.currentState?.pushNamed(AppRoutes.setWeeklyGoalRoute).then((val) {
      updateWeekGoal((val as int?));
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return DefaultAnimationWidget(
      offsetStartX: -70,
      translationMs: 1000,
      child: GestureDetector(
        onTap: () { navigateToSetWeekGoal(context); },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: h*11/1000, horizontal: 20),
          padding: EdgeInsets.all(h*23/1000),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey[100]?.withOpacity(0.525),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("WEEK GOAL", style: TextStyle(fontWeight: FontWeight.w700,
                      fontSize: h*22.1/1000, letterSpacing: -0.35)),
                  IconButton(onPressed: () { navigateToSetWeekGoal(context); },
                      iconSize: h*17/1000,
                      style: const ButtonStyle(
                          minimumSize: MaterialStatePropertyAll(Size(0, 0)),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      icon: Icon(Icons.edit_rounded, color: Colors.blueGrey[300])),
                  const Spacer(),
                  Text("${weeklyTrackers.length}/$weekGoalNumber",
                    style: TextStyle(fontSize: h*16/1000,
                      letterSpacing:1.0,fontWeight: FontWeight.w700, color: AppStyles.primaryColorDarker),)
                ],
              ),
              SizedBox(height: h* 12/1000),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (index) {
                  final now = DateTime.now();
                  final date = DateTime(weekStartDate.year,weekStartDate.month,weekStartDate.day+index);
                  final hasDate = weeklyTrackers.any((t) => t.date.difference(date).inDays==0 && t.date.day==date.day);
                  final isToday = DateTime(now.year,now.month,now.day).difference(date).inHours==0;
                  return CircleAvatar(
                    radius: h * 19/1000,
                    backgroundColor: (hasDate)
                        ?  AppStyles.primaryColorDarker
                        : Colors.grey[200],
                    child: (hasDate)
                        ? Icon(Icons.check_rounded,
                           color: Colors.white,size: h*26/1000)
                        : Text("${date.day}",

                          style: TextStyle(fontWeight: FontWeight.w700,
                          fontSize: h*17/1000,
                          color: isToday ? AppStyles.primaryColorDarker
                            : Colors.blueGrey[300]
                      ),
                    ),
                  );
                }
               )
              )
            ],
          ),
        ),
      ),
    );
  }
}
