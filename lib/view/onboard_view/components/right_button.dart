import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';
import '../../../view_model/onboard_view_model/onboard_cubit.dart';


class RightButton extends StatelessWidget {
  final PageController controller;
  final OnboardCubit cubit;
  final BuildContext context;

  const RightButton(this.controller, this.cubit, this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
        color: AppStyles.primaryColorDarker,
        splashColor: Colors.cyan,
        padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 19),
        elevation: 20,
        minWidth: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        onPressed: () { cubit.rightButtonEvent(controller, context); },
        child: Text(
          cubit.rightButtonText,
          style: AppStyles.textButtonStyle(),

        )
    );
  }
}