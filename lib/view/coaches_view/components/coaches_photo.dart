import 'package:flutter/material.dart';
import '../../../shared/constants/assets_data.dart';

class CoachPhoto extends StatelessWidget {
  final String gender;


  const CoachPhoto(this.gender, {super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(AssetsData.profileImageUrls[gender]["large"], height: 80,)
    );
  }
}