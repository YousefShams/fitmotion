import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../data/local/local_api.dart';
import '../../../data/network/remote_api.dart';
import '../../../repository/user_repository.dart';


class LeaderboardsCurrentUserInfo extends StatelessWidget {
  final String userName;
  final String userImgPath;
  final int totalScore;
  const LeaderboardsCurrentUserInfo({Key? key, required this.userName, required this.totalScore, required this.userImgPath}) : super(key: key);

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


    return  Container(
        padding: const EdgeInsets.only(left: 18,top: 18,),
        child: Row(
          children: [
           Container(
             width: 65,height: 65,
             decoration: BoxDecoration(
               shape: BoxShape.circle,
               image: DecorationImage(
                   image: (userImgPath.contains("http"))?
                   Image.network(userImgPath).image:
                   Image.asset(userImgPath).image,
                 fit: BoxFit.cover,
               ),
             ),
           ),
           const SizedBox(width: 20.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                 totalScore.toString(),
                  style: const TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                  ),
                ),
                 Divider(height: 4,),
                 Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w700,

                  ),
                ),

              ],
            ),
          ],
        ),
      );
  }
}
