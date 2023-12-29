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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: 5),
                      child: Text("Optimal Detection Guidelines",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)
                      ),
                    ),
                  ),
                  IconButton(onPressed: (){Navigator.pop(context);},
                      iconSize : 40 , icon: const Icon(Icons.arrow_drop_down_rounded)
                  )
                ]
            ),
            const SizedBox(height: 20),
            const Text("For optimal detection and tracking of your body, follow these 8 guidelines:\n\n", style: style,),
            const Text("1) Choose an environment with good lightening, avoiding overly bright or dim lighting.\n",style: style,),
            const Text("2) Make sure that your face or the side of your face is completely visible to the camera (avoid anything that can cover or hide a part of your face).\n", style: style),
            const Text("3) If your body is not being detected properly, make sure to slowly wave with your hands towards the camera.\n", style: style),
            const Text("4) Avoid wearing over-sized and baggy clothes.\n", style: style),
            const Text("5) It's strongly recommended to place yourself in a spot with a background that has minimal objects and colors.\n",style: style,),
            const Text("6) It's highly recommended to ensure a clear contrast in colors between your body/clothing and the background; for instance, dark clothes on a light background work well.\n",style: style,),
            const Text("7) Position yourself as close as possible to the camera, ensuring your entire body is visible within the camera frame. Adjust screen orientation as needed for exercises using the button next to 'Done' button.\n", style: style),
            const Text("8) Perform fitness exercises slowly for better results.\n", style: style),
          ],
        ),
      ),
    );
  }
}
