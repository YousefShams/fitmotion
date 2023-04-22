import 'package:flutter/material.dart';
import 'package:onboarding/shared/enums/activity_categories_enum.dart';
import '../../../shared/routes/app_routes.dart';
import 'explore_button_image_container.dart';
import 'explore_button_text.dart';

class ExploreButton extends StatelessWidget {
  final Color color;
  final String title;
  final String subtitle;
  final ActivityCategory category;
  final String imgPath;
  const ExploreButton({Key? key, required this.color, required this.title, required this.subtitle, required this.category, required this.imgPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final textWidth = w*0.45;
    final imageWidth = w*0.35;

    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, AppRoutes.programExercisesRoute, arguments: category);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
                color: color.withOpacity(0.17),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(70),
                  topRight:Radius.circular(300),
                  bottomLeft: Radius.circular(70),
                  bottomRight:Radius.circular(300),
                )
            ),
            child: Row(
              children: [
                SizedBox(
                  width: textWidth,
                  child: FittedBox(child: ExploreButtonText(title: title, subtitle: subtitle)),
                ),
              ],
            ),
          ),
          Align(
            alignment: const Alignment(0.95,0),
            child: ExploreButtonImage(color: color, imgPath: imgPath, width: imageWidth),
          )
        ],
      ),
    );
  }
}
