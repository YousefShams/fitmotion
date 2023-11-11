import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';
import '../../../view_model/onboard_view_model/onboard_cubit.dart';



class OnBoardTitle extends StatelessWidget {
  final int index;
  final BuildContext context;
  final OnboardCubit cubit;

  const OnBoardTitle(this.context, this.index, this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
        cubit.onBoard[index]["title"].toString(),
        style: AppStyles.onboardTitleStyle(context)
    );
  }
}