import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';
import '../../../view_model/onboard_view_model/onboard_cubit.dart';


class LeftButton extends StatelessWidget {
  final PageController controller;
  final OnboardCubit cubit;
  final BuildContext context;

  const LeftButton(this.controller, this.cubit, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        backgroundColor: AppStyles.primaryColorDarker,
        splashColor: Colors.cyan,
        heroTag: "left",
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () {
          cubit.leftButtonEvent(controller, context);
        },

        child: Text(
          cubit.leftButtonText,
          textScaleFactor: 0.9,
          style: AppStyles.textButtonStyle(),
        ) //,
    );
  }
}