import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../shared/components/image_loading_indicator.dart';
import '../../../shared/constants/assets_data.dart';

class CoachPhoto extends StatelessWidget {
  final String gender;
  final String? imgUrl;


  const CoachPhoto(this.gender, this.imgUrl, {super.key});

  Widget getPlaceholderImage() {
    return Image.asset(AssetsData.profileImageUrls[gender]["large"], height: 80,);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: (imgUrl == null) ?
         getPlaceholderImage() :
        CachedNetworkImage(
          imageUrl: imgUrl.toString(),
          height: 80,
          width: 80,
          fit: BoxFit.cover,
          progressIndicatorBuilder: (context, string, downloadProgress) =>
              ImageLoadingIndicator(progress: downloadProgress.progress)

        )
    );
  }
}