import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class ExercisePoseImage extends StatelessWidget {
  final String imgPath;
  const ExercisePoseImage({Key? key, required this.imgPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.fromLTRB(20,40,0,0),
          padding: const EdgeInsets.all(10),
          width: 60, height: 60,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: AppStyles.boxShadow(),
              border: Border.all(color: AppStyles.primaryColor, width: 2),
              color: Colors.black.withOpacity(0.5)
          ),
          child: Image.asset(imgPath, fit: BoxFit.contain,),
        ),
      ),
    );
  }
}
