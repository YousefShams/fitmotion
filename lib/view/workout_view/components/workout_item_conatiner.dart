import 'package:flutter/material.dart';

import '../../../shared/styles/AppStyles.dart';

class WorkoutItemContainer extends StatelessWidget {
  final Widget title;
  final Widget image;
  final Widget details;
  final double height;
  final double width;
  const WorkoutItemContainer({required this.title, required this.image, required this.details, required this.width, required this.height, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(25),
            bottomLeft: Radius.circular(25),
            topLeft: Radius.circular(75),
            topRight: Radius.circular(75)
        ),
        gradient: LinearGradient(
          colors: [Color.fromARGB(255, 178, 22, 233), AppStyles.primaryColor],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(25),
              bottomLeft: Radius.circular(25),
              topLeft: Radius.circular(75),
              topRight: Radius.circular(75)
          ),
          color: Colors.white,
        ),
        child: Container(
          height: height,
          width: width,
          padding: const EdgeInsets.fromLTRB(9,7,9,0),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(25),
                bottomLeft: Radius.circular(25),
                topLeft: Radius.circular(75),
                topRight: Radius.circular(75)
            ),
            gradient: LinearGradient(
              colors: [AppStyles.primaryColor.withOpacity(0.5), Colors.white.withOpacity(0)],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              title, image, details
            ],
          ),
        ),
      ),
    );
  }
}
