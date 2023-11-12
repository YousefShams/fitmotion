import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/view_model/plans_view_model/cubit.dart';
import 'package:onboarding/view_model/plans_view_model/states.dart';
import '../../shared/components/page_subtitle.dart';
import 'components/plan_button.dart';
import 'components/plans_title.dart';


class PlansScreen extends StatelessWidget {
  const PlansScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_)=>PlansCubit(UserRepository(LocalApi(), RemoteApi()))..getPlans(),
      child: BlocBuilder<PlansCubit,PlansState>(
        builder: (context,state) {
          final cubit = PlansCubit.get(context);
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PlansTitle(),
                const PageSubtitle(subtitle: AppStrings.monthlyPlans),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: cubit.monthlyPlans.length,
                  itemBuilder: (context, index) => PlanButton(
                      monthlyPlan: cubit.monthlyPlans[index],
                      key: Key("$index")
                  )
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
