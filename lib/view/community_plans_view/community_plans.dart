import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/wavy_title.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/view/community_plans_view/components/community_plans_list.dart';
import 'package:onboarding/view/community_plans_view/components/community_plans_title.dart';
import 'package:onboarding/view_model/community_plans_view_model/cubit.dart';
import 'package:onboarding/view_model/community_plans_view_model/states.dart';

class CommunityPlansScreen extends StatelessWidget {
  const CommunityPlansScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CommunityCubit(UserRepository(LocalApi(), RemoteApi()))..init(),
      child: BlocBuilder<CommunityCubit,CommunityState>(
        builder: (cubitContext,state) {
          final cubit = CommunityCubit.get(cubitContext);
          return Scaffold(
            appBar: FitkitAppBarWithBack(context),
            body: SafeArea(
              child: Column(
                children: [
                  const WavyTitle(title: AppStrings.communityPlans),
                  CommunityPlanTitle(
                    onTogglePlanType: cubit.onTogglePlanType,
                    isMonthly: cubit.isMonthly
                  ),
                  CommunityPlansList(
                    isMonthly: cubit.isMonthly,
                    plans: cubit.currentViewPlans,
                    onLike: cubit.onLikeToggle,
                    getIsLiked: cubit.getIsLiked,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
