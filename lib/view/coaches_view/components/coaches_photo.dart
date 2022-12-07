import 'package:flutter/material.dart';
import '../../../shared/constants/assets_data.dart';

class CoachPhoto extends StatelessWidget {
  final String gender;
  final String? imgUrl;


  const CoachPhoto(this.gender, this.imgUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: (imgUrl == null || (MediaQuery.of(context).size.width>490)) ?  Image.asset(AssetsData.profileImageUrls[gender]["large"], height: 80,)
            : Image.network(
          imgUrl.toString(),
          height: 80,
          width: 80,
          fit: BoxFit.cover,
          isAntiAlias: true,
          loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loading) {
            if (loading == null) return child;
            return Center(
              child: FittedBox(
                child: Container(
                  padding: const EdgeInsets.all(7.0),
                  height: 80, width: 80,
                  child: CircularProgressIndicator(
                    strokeWidth: 10,
                    value: (loading.expectedTotalBytes != null)
                        ? (loading.cumulativeBytesLoaded/loading.expectedTotalBytes!)-0.004 : null,
                  ),
                ),
              ),
            );
          },
        )
    );
  }
}