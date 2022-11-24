import 'package:flutter/material.dart';
import '../constants/assets_data.dart';

class BrandingImage extends StatelessWidget {
  const BrandingImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(AssetsData.brandingImage, height: 38,);
  }
}