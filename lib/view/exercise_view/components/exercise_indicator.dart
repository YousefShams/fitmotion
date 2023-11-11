import 'package:flutter/material.dart';
import '../../../shared/styles/app_styles.dart';

class ExerciseIndicator extends StatelessWidget {
  final double factor;
  const ExerciseIndicator({Key? key, required this.factor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 10,
      width: double.infinity,
      child: FractionallySizedBox(
        alignment: Alignment.topLeft,
        heightFactor: 1, widthFactor: factor,
        child: Container(
          decoration: const BoxDecoration(
            color: AppStyles.primaryColor,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              )
          ),
        ),
      ),
    );
  }
}
