import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../view_model/coach_report_view_model/coach_report_cubit.dart';
import '../../../view_model/coach_report_view_model/coach_report_states.dart';


class CoachReportBloc extends StatelessWidget {
  final Function(CoachReportCubit cubit) builder;
  const CoachReportBloc({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CoachReportCubit()..calculateBestAndWorstAngles(),
      child: BlocBuilder<CoachReportCubit,CoachReportState>(
        builder: (context, state) {
         CoachReportCubit cubit = CoachReportCubit.get(context);
         return builder(cubit);
        }
      ),
    );
  }
}
