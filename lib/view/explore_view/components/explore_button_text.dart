import 'package:flutter/material.dart';

class ExploreButtonText extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final double height;
  const ExploreButtonText({Key? key, required this.title,
    required this.subtitle, required this.color,
    required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20,10,5,10),
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              topRight: Radius.circular(0),
              bottomRight: Radius.circular(0)
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(flex: 2),
            Text(title, maxLines: 2, overflow: TextOverflow.clip,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            Spacer(flex: title.length>13 ? 2 : 1,),
            Text(subtitle.toLowerCase(), maxLines: 2, overflow: TextOverflow.clip,
                style: TextStyle(fontSize: 13,
                    fontWeight: FontWeight.w300, color: Colors.blueGrey[300])),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
