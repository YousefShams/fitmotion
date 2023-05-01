import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../model/user_model.dart';
import '../../../view_model/leaderboards_view_model/leaderboards_cubit.dart';

class AllUsersScore extends StatelessWidget {
  final List<UserModel> users;

  const AllUsersScore({Key? key, required this.users}) :

        super(key: key);

  @override
  Widget build(BuildContext context) {
    //1
    LeaderboardsCubit cubit = BlocProvider.of(context);
    return Expanded(
      child: ListView.builder(
        itemCount: users.length,
        itemBuilder: (BuildContext context, int index) {
          final UserModel user = users[index];

          //2
          final userImgUrl = cubit.getUserImagePath(user.imgUrl, user.gender);
          return Container(
            padding: const EdgeInsets.only(left: 10,top: 18,),
            child: Row(
              children: [
                const Icon(Icons.arrow_drop_up_rounded,size: 50,color: Color(0xFF00FF92),),
                Text("${index+1}",style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w900,),),
                const SizedBox(width: 10,),
                Container(
                  width: 50,height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      //3
                      image: (userImgUrl.contains("http"))?
                      Image.network(userImgUrl).image:
                      Image.asset(userImgUrl).image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 20.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[

                    Text(
                      user.name,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(height: 4,),
                    Text(
                      user.totalScore.toString(),
                      style: TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.blueGrey,
                      ),
                    ),

                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
