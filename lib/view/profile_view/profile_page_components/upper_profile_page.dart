import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../shared/styles/AppStyles.dart';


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

            child: ProfileImage(imgUrl: imgPath),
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
      decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [AppStyles.primaryColor,AppStyles.primaryColorDarker,]),
          borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )
      ),
      width: double.infinity,
      height: coverHeight1,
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
          placeholder: (context, url) => const CircularProgressIndicator(),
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
          Text(name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}




