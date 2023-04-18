import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ExploreButtonImage extends StatelessWidget {
  final Color color;
  final String imgPath;
  final double width;
  const ExploreButtonImage({Key? key, required this.color, required this.imgPath, required this.width}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: width,
      height: width,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withOpacity(0.7), offset: const Offset(-5, 0), blurRadius: 7)]
      ),
      child: (imgPath.contains("json")) ?
      Lottie.asset(imgPath, width: width*1.5 , fit: BoxFit.cover) : Image.asset(imgPath, width: width),
    );
  }
}
