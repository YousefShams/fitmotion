import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/assets_data.dart';

class BrandingImage extends StatelessWidget {
  const BrandingImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(AssetsData.brandingImage, height: 39);
  }
}