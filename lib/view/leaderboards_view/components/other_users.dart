import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/view_model/leaderboards_view_model/leaderboards_cubit.dart';
import '../../../model/user_model.dart';

class OtherUsers extends StatelessWidget {
  final List<UserModel> users;

  const OtherUsers({Key? key, required this.users}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    LeaderboardsCubit cubit = BlocProvider.of(context);
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: users.length,
          itemBuilder: (BuildContext context, int index) {
            final UserModel user = users[index];
            final userImgUrl = cubit.getUserImagePath(user.imgUrl, user.gender);

            return Container(
              padding: const EdgeInsets.only(left: 10,top: 30,),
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
                        Text(
                          user.name,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: const TextStyle(
                            fontSize: 17.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(height: 4, color: Colors.transparent),
                        Text(
                          user.totalScore.toString(),
                          style: const TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
