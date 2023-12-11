import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_animation.dart';
import 'package:fitmotion/view_model/leaderboards_view_model/leaderboards_states.dart';
import '../../../model/user_model.dart';
import '../../../shared/services/utils.dart';
import '../../../shared/styles/app_styles.dart';

class LeaderboardsAllUsersScore extends StatelessWidget {
  final List<UserModel> users;
  final ScrollController controller;
  final LeaderboardsState state;
  final UserModel? currentUser;
  const LeaderboardsAllUsersScore({Key? key, required this.users,
    required this.controller, required this.state, required this.currentUser}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: ListView.builder(
        controller: controller,
        physics: const BouncingScrollPhysics(),
        itemCount: users.length,
        itemBuilder: (BuildContext context, int index) {
          final UserModel user = users[index];
          final userImgUrl = Utils.getUserImagePath(user.imgUrl, user.gender);
          return DefaultAnimationWidget(
            offsetStartX: 30 * (index+1),
            child: Padding(
              padding: const EdgeInsets.only(left: 10,top: 10, right: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 3),
                decoration: BoxDecoration(
                  color: user.id==currentUser?.id ? AppStyles.navBarColor.withOpacity(0.2) : null,
                  borderRadius: BorderRadius.circular(24)
                ),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_drop_up_rounded,size: 40,color: Color(0xFF00FF92),),
                    const SizedBox(width: 5),
                    Text("${index+1}",style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w900,),),
                    const SizedBox(width: 20,),
                    Container(width: 50, height: 50,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, image: DecorationImage(
                            image: (userImgUrl.contains("http")) ?
                            CachedNetworkImageProvider(userImgUrl)
                                : Image.asset(userImgUrl).image,
                            fit: BoxFit.cover
                        )
                        )
                    ),
                    const SizedBox(width: 20.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:[
                          Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Text(
                              Utils.capitalizeText(user.name),
                              maxLines: 1,
                              overflow: TextOverflow.clip,
                              style: const TextStyle(
                                fontSize: 17.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Divider(height: 4, color: Colors.transparent),
                          Text(
                            user.totalScore.toString(),
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.blueGrey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
