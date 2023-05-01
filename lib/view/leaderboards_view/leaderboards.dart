import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/local/local_api.dart';
import '../../data/network/remote_api.dart';
import '../../repository/user_repository.dart';
import '../../shared/components/loading_screen.dart';
import '../../view_model/leaderboards_view_model/leaderboards_cubit.dart';
import '../../view_model/leaderboards_view_model/leaderboards_states.dart';
import 'components/buttons_scrolling_row.dart';
import 'components/leaderboards_cureent_user_info.dart';
import 'components/leaderboards_title.dart';
import 'components/all_users_score.dart';

class LeaderboardsScreen extends StatelessWidget {
  const LeaderboardsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LeaderboardsCubit>(
      create: (BuildContext context) => LeaderboardsCubit(UserRepository(LocalApi(), RemoteApi()))..getAllUsers(),
      child: BlocConsumer<LeaderboardsCubit, LeaderboardsState>(
        listener: (BuildContext context, LeaderboardsState state) {
          // Add listener logic here
        },
        builder: (BuildContext context, LeaderboardsState state) {
          var cubit = BlocProvider.of<LeaderboardsCubit>(context);
          if (state is LeaderboardsLoadingState) {
            return const LoadingScreen();
          } else {
            return Scaffold(
              body: Column(
                children: [
                  const LeaderboardsTitle(),
                  LeaderboardsCurrentUserInfo(
                    userName: cubit.currentUser!.name,
                    userImgPath: cubit.userImgPath,
                    totalScore: cubit.currentUser!.totalScore,
                  ),
                  const SizedBox(height: 10,),
                  ButtonsScrollingRow(
                    onViewAllPressed: () {
                      cubit.onAllPressed();
                    }, leaderboardsCubit: cubit,
                  ),
                  AllUsersScore(users: cubit.viewUsers),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
