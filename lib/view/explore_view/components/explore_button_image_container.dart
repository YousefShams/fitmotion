import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ExploreButtonImage extends StatefulWidget {
  final Color color;
  final Color bgColor;
  final String imgPath;
  final double height;
  final double bgHeight;

  const ExploreButtonImage({Key? key, required this.color,
    required this.imgPath, required this.height,
    required this.bgColor, required this.bgHeight}) : super(key: key);

  @override
  State<ExploreButtonImage> createState() => _ExploreButtonImageState();
}

class _ExploreButtonImageState extends State<ExploreButtonImage> {

  bool loaded = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          width: widget.height/2,
          height: widget.bgHeight,
          decoration: BoxDecoration(
            color: widget.bgColor,
            borderRadius : const BorderRadius.only(
              topLeft: Radius.circular(0),
              bottomLeft: Radius.circular(0),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20)
            )
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(500),
          child: Container(
            alignment: Alignment.center,
            width: widget.height,
            height: widget.height,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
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
