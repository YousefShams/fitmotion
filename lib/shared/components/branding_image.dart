import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/assets_data.dart';

class BrandingImage extends StatelessWidget {
  const BrandingImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
        scaleY: 1.1,
        child: SvgPicture.asset(AssetsData.brandingImage, height: 36));
  }
}