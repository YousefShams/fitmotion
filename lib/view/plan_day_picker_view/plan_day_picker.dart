import 'package:flutter/material.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/view/plan_day_picker_view/components/plan_day_container.dart';
import '../../shared/components/wavy_image_title.dart';

class PlanDayPickerScreen extends StatefulWidget {
  const PlanDayPickerScreen({Key? key}) : super(key: key);

  @override
  State<PlanDayPickerScreen> createState() => _PlanDayPickerScreenState();
}

class _PlanDayPickerScreenState extends State<PlanDayPickerScreen> {
  int activeStep = 0;
  int initialStep = 0;
  MonthlyPlan? monthlyPlan;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      monthlyPlan = ModalRoute.of(context)!.settings.arguments as MonthlyPlan;
      initialStep = (monthlyPlan!.currentDay/7).ceil() -1;
      activeStep = initialStep;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return (monthlyPlan==null) ? const SizedBox.shrink() : Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WavyImageTitle(title: "${monthlyPlan!.name} Plan",
                animationAsset: monthlyPlan!.animationPath),
              Stepper(
                currentStep: activeStep,
                onStepTapped: (index) { setState(() { activeStep = index; }); },
                margin: EdgeInsets.zero,
                controlsBuilder: (x,y) { return const SizedBox.shrink(); },
                steps: List.generate(4, (index) =>
                    Step(
                      isActive: initialStep >= index,
                      title: Text("Week ${index+1}"),
                      state: initialStep > index ? StepState.complete : StepState.indexed,
                      content: PlanDayContainer(weekIndex: index,
                          daysCompleted: monthlyPlan!.daysCompleted,
                        monthlyPlan: monthlyPlan!,),
                    )
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
