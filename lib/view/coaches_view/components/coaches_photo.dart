import 'package:flutter/material.dart';
import '../../../shared/components/image_loading_indicator.dart';
import '../../../shared/constants/assets_data.dart';

class CoachPhoto extends StatelessWidget {
  final String gender;
  final String? imgUrl;


  const CoachPhoto(this.gender, this.imgUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: (imgUrl == null || (w > 490) ) ?
        Image.asset(AssetsData.profileImageUrls[gender]["large"], height: 80,) :
        Image.network(
          imgUrl.toString(),
          height: 80,
          width: 80,
          fit: BoxFit.cover,
          isAntiAlias: true,
          loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loading) {
            if (loading == null) return child;
            return ImageLoadingIndicator(loading: loading);
          },
        )
    );
  }
}