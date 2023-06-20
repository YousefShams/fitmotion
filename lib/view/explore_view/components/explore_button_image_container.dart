import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ExploreButtonImage extends StatefulWidget {
  final Color color;
  final String imgPath;
  final double width;
  const ExploreButtonImage({Key? key, required this.color, required this.imgPath, required this.width}) : super(key: key);

  @override
  State<ExploreButtonImage> createState() => _ExploreButtonImageState();
}

class _ExploreButtonImageState extends State<ExploreButtonImage> {

  bool loaded = false;

  @override
  Widget build(BuildContext context) {
    final width =widget.width*1.5;
    return ClipRRect(
      borderRadius: BorderRadius.circular(500),
      child: Container(
        alignment: Alignment.center,
        width: widget.width,
        height: widget.width,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: widget.color.withOpacity(0.7), offset: const Offset(-5, 0), blurRadius: 7)]
        ),
        child: (widget.imgPath.contains("json")) ? AnimatedCrossFade(
          duration: const Duration(seconds: 1),
          crossFadeState: loaded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          secondChild: SizedBox(width: width, height: width),
          firstChild: Lottie.asset(widget.imgPath, width: width , fit: BoxFit.cover, onLoaded: (_) { setState(() {
            loaded = true;
          }); }, key: Key(widget.imgPath)),
        ) : Image.asset(widget.imgPath, width: widget.width),
      ),
    );


  }
}
