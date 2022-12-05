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
            : Image.network(imgUrl.toString(), height: 80, fit: BoxFit.cover, isAntiAlias: true,)
    );
  }
}