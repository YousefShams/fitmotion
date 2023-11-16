import 'package:flutter/material.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_public_switch.dart';
import 'package:onboarding/view_model/add_plan_view_model/cubit.dart';
import 'add_plan_name field.dart';
import 'package:onboarding/shared/components/page_subtitle.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/view/add_plan_view/components/add_plan_duration.dart';


class AddPlanGeneralPage extends StatelessWidget {
  final AddPlanCubit cubit;
  const AddPlanGeneralPage({Key? key, required this.cubit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageSubtitle(subtitle: AppStrings.planGeneralInfo),
        AddPlanNameField(controller: cubit.planNameController),
        AddPlanDuration(cubit.planDuration, cubit.onDurationChange),
        AddPlanPublicSwitch(onToggle: cubit.togglePublic, public: cubit.public)
      ],
    );
  }
}
