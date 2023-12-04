import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/services/utils.dart';

import '../../../shared/routes/app_routes.dart';
import '../../../shared/styles/app_styles.dart';

const double coverHeight1 =120;

class UpperProfilePage extends StatelessWidget {
  final String imgPath;
  const UpperProfilePage({required this.imgPath, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    return SizedBox(
      height: 180,
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          const Align(
            alignment: AlignmentDirectional.topCenter,
            child: CoverImage(),
          ),
          Positioned(
            child: Stack(
              alignment: AlignmentDirectional.bottomEnd,
              children: [
                ProfileImage(imgUrl: imgPath),
                GestureDetector(
                  onTap: () { Navigator.pushReplacementNamed(context, AppRoutes.editProfileRoute); },
                  child: Container(
                    padding: const EdgeInsets.all(8.5),
                    decoration: BoxDecoration(
                      color: AppStyles.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(width: 4, color: Theme.of(context).scaffoldBackgroundColor)
                    ),
                    child: const Icon(Icons.edit_rounded, color: Colors.black),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CoverImage extends StatelessWidget {
  const CoverImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container (
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.fromLTRB(10,10,10,0),
      decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [AppStyles.primaryColor,AppStyles.primaryColorDarker,]),
          borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )
      ),
      width: double.infinity,
      height: coverHeight1,
      child: Row(children: [Lottie.asset(AssetsData.starsImage),Expanded(child: Lottie.asset(AssetsData.starsImage))],),
    );
  }
}

class ProfileImage extends StatelessWidget {
  final String imgUrl;
  final File? imgFile;
  const ProfileImage({required this.imgUrl,Key? key, this.imgFile}) : super(key: key);

  Widget getImageContainer(ImageProvider imgProvider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.greenAccent,
        shape: BoxShape.circle,
        image: DecorationImage(image: imgProvider, fit: BoxFit.cover),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return  CircleAvatar(
      radius: 65,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: CircleAvatar(
        radius: 60,
        backgroundColor: Colors.transparent,
        child: (imgFile != null) ?
            getImageContainer(Image.file(imgFile!, fit: BoxFit.cover,).image):
        imgUrl.contains("http") ?
        CachedNetworkImage(
          imageBuilder: (context, imgProvider) => getImageContainer(imgProvider),
          imageUrl: imgUrl,
        )
            : getImageContainer(Image.asset(imgUrl).image),
      ),
    );
  }
}

class UserName extends StatelessWidget {
  final String name;
  const UserName({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children:  [
          Text(Utils.capitalizeText(name),
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}




