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
    const buttonHeight = 150.0;
    const bgHeight = (buttonHeight-20);
    final bgColor = color.withOpacity(0.17);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20,0,20,20),
      child: GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, AppRoutes.programExercisesRoute, arguments: category);
        },
        child: SizedBox(
          height: buttonHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ExploreButtonText(title: title, subtitle: subtitle,
                color: bgColor, height : bgHeight),
              ExploreButtonImage(color: color, imgPath: imgPath,
                  bgColor: bgColor, height: buttonHeight, bgHeight : bgHeight)
            ],
          ),
        ),
      ),
    );
  }
}
