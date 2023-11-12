import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PlanButtonImage extends StatefulWidget {
  final Color color;
  final Color bgColor;
  final String imgPath;
  final double height;
  final double bgHeight;

  const PlanButtonImage({Key? key, required this.color,
    required this.imgPath, required this.height,
    required this.bgColor, required this.bgHeight}) : super(key: key);

  @override
  State<PlanButtonImage> createState() => _ExploreButtonImageState();
}

class _ExploreButtonImageState extends State<PlanButtonImage> {

  bool loaded = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          width: widget.height/2,
          height: widget.bgHeight,
          decoration: BoxDecoration(color: widget.bgColor),
        ),
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(50),
            topLeft: Radius.circular(50),
            bottomLeft: Radius.circular(50),
            bottomRight: Radius.circular(50)
          ),
          child: Container(
            alignment: Alignment.center,
            width: widget.height,
            height: widget.height,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: widget.color,
                boxShadow: [BoxShadow(color: widget.color.withOpacity(0.7), offset: const Offset(-5, 0), blurRadius: 7)]
            ),
            child: (widget.imgPath.contains("json")) ? AnimatedCrossFade(
              duration: const Duration(seconds: 1),
              crossFadeState: loaded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              secondChild: SizedBox(width: widget.height, height: widget.height),
              firstChild: Lottie.asset(widget.imgPath, height: widget.height,
                  fit: BoxFit.contain, onLoaded: (_) { setState(() {
                loaded = true;
              }); }, key: Key(widget.imgPath)),
            ) : Image.asset(widget.imgPath, width: widget.height),
          ),
        )
      ],
    );


  }
}
