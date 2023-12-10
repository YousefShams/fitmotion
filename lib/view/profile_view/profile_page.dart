import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/components/animated_opacity_widget.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';
import 'package:fitmotion/view_model/profile_view_model/profile_cubit.dart';
import 'package:fitmotion/view_model/profile_view_model/profile_states.dart';
import '../../shared/components/app_bar.dart';
import 'profile_page_components/profile_page_body.dart';
import 'profile_page_components/upper_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (BuildContext context)=>
        ProfileCubit(UserRepository(LocalApi(), RemoteApi()))..getUser(),
        child: BlocBuilder<ProfileCubit,ProfileStates>(
        builder: (context, state){
          ProfileCubit cubit = ProfileCubit.get(context);

          if(state is ProfileLoadingState) {
            return const LoadingScreen();
          } else {
              return RefreshIndicator(
                onRefresh: () async { await cubit.getUser(); },
                child: AnimatedOpacityTransition(
                  Scaffold(
                      appBar: FitmotionAppBar(context),
                      body : ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          UpperProfilePage(imgPath: cubit.imgUrl),
                          UserName(name: cubit.user.name),
                          const ProfilePageBody(),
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
