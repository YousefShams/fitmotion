import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/animated_opacity_widget.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/view_model/profile_view_model/profile_cubit.dart';
import 'package:onboarding/view_model/profile_view_model/profile_states.dart';
import 'profile_page_components/profile_page_body.dart';
import 'profile_page_components/upper_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (BuildContext context)=>
        ProfileCubit(UserRepository(LocalApi(), RemoteApi()))..getUser(),
        child:  BlocConsumer<ProfileCubit,ProfileStates>(
        listener:(context, state){} ,
        builder: (context, state){
          ProfileCubit cubit = ProfileCubit.get(context);

          if(state is ProfileLoadingState)
          {
            return const LoadingScreen();
          }
          else
            {
              return RefreshIndicator(
                onRefresh: () async {await cubit.getUser();},
                child: Scaffold(
                  body: AnimatedOpacityTransition(
                      ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          UpperProfilePage(imgPath: cubit.imgUrl),
                          UserName(name: cubit.user.name),
                          const ProfilePageBody(),
                          const SizedBox(height: 70)
                        ],
                      )
                  ),
                ),
              );
            }

        },
      ),
    );

  }
}
