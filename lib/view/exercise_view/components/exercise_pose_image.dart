import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';

class ExercisePoseImage extends StatelessWidget {
  final String imgPath;
  const ExercisePoseImage({Key? key, required this.imgPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const size = 85.0;
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(5),
        width: size, height: size,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: AppStyles.boxShadow(),
            border: Border.all(color: AppStyles.primaryColor, width: 2),
            color: Colors.black.withOpacity(0.5)
        ),
        child: (!imgPath.contains("json")) ? (
            imgPath.contains('svg')
            ? SvgPicture.asset(imgPath, fit: BoxFit.contain)
            : Image.asset(imgPath, fit: BoxFit.contain)
        ) :
        Lottie.asset(imgPath, fit: BoxFit.contain),
      ),
    );
  }
}
