import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../shared/constants/assets_data.dart';


class ExerciseBackground extends StatelessWidget {

  const ExerciseBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        decoration: BoxDecoration(
            color: const Color.fromRGBO(10, 13, 20, 1),
            borderRadius: BorderRadius.circular(24),
            image: DecorationImage(
              image: Image.asset(AssetsData.dumbellsImage).image,
              repeat: ImageRepeat.repeat,
              opacity: 0.5
            )
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaY: 11, sigmaX: 14),
          child: Container(color: Colors.black.withOpacity(0.0)),
        ),
      ),
    );
  }
}
