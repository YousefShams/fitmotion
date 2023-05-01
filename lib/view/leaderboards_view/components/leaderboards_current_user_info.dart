import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';


class LeaderboardsCurrentUserInfo extends StatelessWidget {
  final String userName;
  final String userImgPath;
  final int totalScore;
  const LeaderboardsCurrentUserInfo({Key? key, required this.userName, required this.totalScore, required this.userImgPath}) : super(key: key);




  @override
  Widget build(BuildContext context) {


    return  Container(
        padding: const EdgeInsets.only(left: 18,top: 18,),
        child: Row(
          children: [
            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                    image: (userImgPath.contains("http")) ? 
                        CachedNetworkImageProvider(userImgPath)
                        : Image.asset(userImgPath).image,
                  fit: BoxFit.cover
                )
              )
            ),
           const SizedBox(width: 20.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                 totalScore.toString(),
                  style: const TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                  ),
                ),
                 const Divider(height: 4,),
                 Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 21.0,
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
