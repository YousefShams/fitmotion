import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';


class InstructionsGuide extends StatelessWidget {
  const InstructionsGuide({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontWeight: FontWeight.w300, fontSize: 12);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Instructions Guide", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),),
                  const SizedBox(width: 20),
                  const FaIcon(FontAwesomeIcons.userNinja, color: AppStyles.primaryColorDarker, size: 25,),
                  const Spacer(),
                  IconButton(onPressed: (){Navigator.pop(context);},
                      iconSize:40 , icon: const Icon(Icons.arrow_drop_down_rounded)
                  )
                ]
            ),
            const SizedBox(height: 20),
            const Text("For a better and more accurate detection and tracking of your body, you need to follow theses instructions:\n\n", style: style,),
            const Text("1) Place yourself in a spot with good lightening\n",style: style,),
            const Text("2) Avoid wearing over-sized and baggy clothes\n",style: style,),
            const Text("3) It's highly recommended to place yourself in a spot where there aren't so many objects and colors in the background\n",style: style,),
            const Text("4) The color of your body and clothes should be different from the background\n",style: style,),
            const Text("5) Be as close as possible to the camera, while your whole body is visible in the camera frame\n", style: style),
            const Text("6) Perform the fitness exercises slowly for better results\n", style: style),
          ],
        ),
      ),
    );
  }
}
