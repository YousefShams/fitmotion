import 'package:flutter/material.dart';



class InstructionsGuide extends StatelessWidget {
  const InstructionsGuide({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontWeight: FontWeight.w300, fontSize: 13);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Helpful Notes", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),),
                  const Spacer(),
                  IconButton(onPressed: (){Navigator.pop(context);},
                      iconSize:40 , icon: const Icon(Icons.arrow_drop_down_rounded)
                  )
                ]
            ),
            const SizedBox(height: 20),
            const Text("For a better and more accurate detection and tracking of your body, you need to keep these instructions in mind:\n\n", style: style,),
            const Text("1) Place the phone in portrait mode.\n",style: style,),
            const Text("2) Place yourself in a spot with good lightening (not so bright and not dim).\n",style: style,),
            const Text("3) Avoid wearing over-sized and baggy clothes.\n", style: style,),
            const Text("4) It's highly recommended to place yourself in a spot where there aren't so many objects and colors in the background.\n",style: style,),
            const Text("5) The color of your body and clothes should be easily distinguishable (different) from the background"
                " (for example: dark colored clothes and light or white background, this combination is good as these colors are different, purple clothes and blue background is bad as these colors aren't easily distinguishable).\n",style: style,),
            const Text("6) Be as close as possible to the camera, while your whole body is visible within the camera frame.\n", style: style),
            const Text("7) Perform fitness exercises slowly for better results.\n", style: style),
          ],
        ),
      ),
    );
  }
}
