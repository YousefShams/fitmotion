import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
const double profileHeight=144;
const double coverHeight =120;
const bottom=profileHeight/2;
const top = coverHeight - profileHeight / 2;

class UpperProfilePage extends StatelessWidget {
  const UpperProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
            margin: const EdgeInsets.only(bottom: bottom),
            child: const buildCoverImage()),


        const Positioned(
          top:top,
          child: buildProfileImage(),

        ),
      ],
    );
  }
}


// ignore: camel_case_types
class buildCoverImage extends StatelessWidget {
  const buildCoverImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container (
      color: Colors.greenAccent,
      width: double.infinity,
      height: coverHeight,
    );
  }
}


// ignore: camel_case_types
class buildProfileImage extends StatelessWidget {
  const buildProfileImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
        imageBuilder: (context, imgProvider) =>
        Container(
          width: profileHeight, height: profileHeight,
          decoration: BoxDecoration(
            color: Colors.greenAccent,
            shape: BoxShape.circle,
            image: DecorationImage(image: imgProvider, fit: BoxFit.cover),
          ),
        ),
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQAdQSTshl8JJ-jdDCL_5WHipwUhJgEwC--w&usqp=CAU');
  }
}

class UserName extends StatelessWidget {
  const UserName({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Text('John Doe',
            style: TextStyle(fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}




