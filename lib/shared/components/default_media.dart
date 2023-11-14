import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DefaultMedia extends StatelessWidget {
  final String asset;
  final double? width;
  final double? height;
  final BoxFit? fit;
  const DefaultMedia({Key? key, required this.asset, this.width, this.height, this.fit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (asset.contains("json"))
        ? Lottie.asset(asset, width: width, height: height, fit: fit)
        : Image.asset(asset, width: width, height: height, fit: fit);
  }
}
