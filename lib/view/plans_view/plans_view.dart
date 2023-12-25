import 'package:fitmotion/view/plans_view/components/plan_discover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/view/explore_view/components/explore_button.dart';
import 'package:fitmotion/view/plans_view/components/plan_delete.dart';
import 'package:fitmotion/view_model/plans_view_model/cubit.dart';
import 'package:fitmotion/view_model/plans_view_model/states.dart';
import '../../shared/components/app_bar.dart';
import '../../shared/components/loading_screen.dart';
import '../../shared/components/page_subtitle.dart';
import '../../shared/styles/app_styles.dart';
import 'components/plan_button.dart';
import 'components/plans_title.dart';


class PlansScreen extends StatelessWidget {
  const PlansScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PlansCubit(UserRepository(LocalApi(), RemoteApi()))..getPlans(),
      child: BlocBuilder<PlansCubit,PlansState>(
        builder: (context,state) {
          final cubit = PlansCubit.get(context);
          return (state is PlansLoadingState) ? const LoadingScreen() :
          Scaffold(
            appBar: FitmotionAppBar(context),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PlansTitle(refresh: cubit.getPlans),
                  const PageSubtitle(subtitle: AppStrings.monthlyPlans),
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: cubit.monthlyPlans.length,
                    itemBuilder: (context, index) => PlanButton(
                      monthlyPlan: cubit.monthlyPlans[index],
                      index: index,
                      key: Key("$index"),
                    ),
                  ),
                  Visibility(
                    visible: cubit.savedMonthlyPlans.isNotEmpty,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const PageSubtitle(subtitle: AppStrings.your4WeekPlans,
                            shouldTopPadding: false),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: cubit.savedMonthlyPlans.length,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) => PlanDelete(
                            onDelete: cubit.onDeleteSavedPlan,
                            monthly: true,
                            plan: cubit.savedMonthlyPlans[index],
                            child: PlanButton(
                              monthlyPlan: cubit.savedMonthlyPlans[index],
                              index: index,
                              key: Key("$index")
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Visibility(
                    visible: cubit.savedDailyPlans.isNotEmpty,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const PageSubtitle(subtitle: AppStrings.yourDailyPlans,
                          shouldTopPadding: false),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: cubit.savedDailyPlans.length,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) => PlanDelete(
                            onDelete: cubit.onDeleteSavedPlan,
                            monthly: false,
                            plan: cubit.savedDailyPlans[index],
                            child: ExploreButton(
                              color: AppStyles.navBarColor,
                              dailyPlan: cubit.savedDailyPlans[index],
                              index: index,
                              key: Key("$index"),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const PlanDiscover(),
                  const SizedBox(height: 70)
                ],
              ),
            ),
            floatingActionButton: Padding(
              padding: const EdgeInsets.only(bottom: kBottomNavigationBarHeight),
              child: FloatingActionButton(
                tooltip: AppStrings.makePlan,
                backgroundColor: AppStyles.primaryColorDark,
                child: const Icon(
                  Icons.add_rounded, size: 30,
                  color: Colors.black
                ),
                onPressed: () {Navigator.pushNamed(context, AppRoutes.addPlanRoute);},
              ),
            ),
          );
        },
      ),
    );
  }
}
