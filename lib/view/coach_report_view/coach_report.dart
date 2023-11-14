import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/view/coach_report_view/components/coach_bottom_sheet.dart';
import 'package:onboarding/view/coach_report_view/components/coach_report_analytics_info.dart';
import 'package:onboarding/view/coach_report_view/components/coach_report_stats.dart';
import 'package:onboarding/view/coach_report_view/components/coach_report_subtitle.dart';
import 'package:onboarding/view/coach_report_view/components/coach_report_title.dart';
import '../../shared/styles/app_styles.dart';
import 'components/coach_report_bloc.dart';


class CoachReportScreen extends StatelessWidget {
  const CoachReportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CoachReportBloc(
      builder: (cubit) =>
          Scaffold(
            appBar: FitkitAppBarWithBack(context),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const CoachReportTitle(),
                  const CoachReportSubtitle(subtitle: "Overall Stats"),
                  CoachReportStats(
                    timeSpent: cubit.timeSpent,
                    exercisesLength: cubit.exercisesLength,
                    caloriesBurnt: cubit.calories.toInt()
                  ),
                  const SizedBox(height: 15),
                  CoachReportSubtitle(subtitle: "Session Analytics",
                  icon: Icons.analytics, onPressed: () async {
                     await showChartBottomSheet(context, cubit.getErrorForChart());
                    }),
                  CoachReportAnalyticsInfo(
                    color: Colors.pink,
                    title: "Part needs improvement",
                    result: cubit.mostErrorAngle,
                    icon: FontAwesomeIcons.userNinja,
                  ),
                  CoachReportAnalyticsInfo(
                    color: AppStyles.primaryColorDarker,
                    title: "Part with best accuracy",
                    result: cubit.mostAccurateAngle,
                    icon: FontAwesomeIcons.medal,
                  ),
                  CoachReportAnalyticsInfo(
                    color: Colors.blue,
                    title: "Most Benefits",
                    result: cubit.getBenefitsValue(),
                    icon: FontAwesomeIcons.dumbbell,
                  ),

                ],
              ),
            ),
          ),
    );
  }
}
