import 'package:cached_network_image/cached_network_image.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/services/utils.dart';


class LeaderboardsCurrentUserInfo extends StatelessWidget {
  final String userName;
  final String userImgPath;
  final int totalScore;
  const LeaderboardsCurrentUserInfo({Key? key, required this.userName, required this.totalScore, required this.userImgPath}) : super(key: key);




  @override
  Widget build(BuildContext context) {
    return DefaultAnimationWidget(
      offsetStartY: -50,
      translationMs: 800,
      child: Container(
        padding: const EdgeInsets.only(left: 18,top: 18, bottom: 30, right: 25),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ("$totalScore".length<6) ? "$totalScore Journey Points" : "$totalScore",
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.blueGrey[400],
                    ),
                  ),
                  const Divider(height: 4, color: Colors.transparent,),
                  Text(
                    Utils.capitalizeText(userName),
                    overflow: TextOverflow.clip,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 21.0,
                      fontWeight: FontWeight.w700,

                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}