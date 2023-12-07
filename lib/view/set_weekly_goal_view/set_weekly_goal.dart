import 'package:flutter/material.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/main.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/shared/components/page_title.dart';
import 'package:onboarding/shared/constants/general_constants.dart';
import 'package:onboarding/shared/styles/app_styles.dart';

class SetWeeklyGoalScreen extends StatefulWidget {
  const SetWeeklyGoalScreen({Key? key}) : super(key: key);

  @override
  State<SetWeeklyGoalScreen> createState() => _SetWeeklyGoalScreenState();
}

class _SetWeeklyGoalScreenState extends State<SetWeeklyGoalScreen> {
  static const _itemExtent = 100.0;
  var controller = ScrollController(initialScrollOffset: _itemExtent*(GeneralConstants.defaultWeekGoalNumber-1));
  late UserRepository userRepo;
  int get currentIndex {
   return (controller.position.pixels/100).round();
  }

  @override
  void initState() {
    super.initState();
    userRepo = UserRepository(LocalApi(), RemoteApi());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context, shadowColor: Theme.of(context).scaffoldBackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const PageTitle("Set your weekly goal"),
            const Text("we recommend you to set it to at least 3 days for"
                " noticeable improvements",
            textAlign: TextAlign.center),
            const SizedBox(height: 35),
            Expanded(
              child: ListWheelScrollView(
                controller: controller,
                itemExtent: _itemExtent,
                overAndUnderCenterOpacity: 0.6,
                children: List.generate(7, (index) =>
                    Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(20),
                      width: double.maxFinite,
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppStyles.primaryColorDark.withOpacity(0.2+(index*0.1)),
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Text(
                        "${index+1} Day${index==0 ? "" : 's'}",
                        style: const TextStyle(fontWeight: FontWeight.w700,fontSize:19)
                      ),
                    )
                )
              ),
            ),
            const SizedBox(height: 40),
            DefaultButton(
              text: "Save", expanded: true, size: 20,
              onPressed: (){
                userRepo.saveWeekGoalNumber(currentIndex).then((_) =>
                    navigatorKey.currentState?.pop(currentIndex+1)
                );
              }
            )
          ],
        ),
      ),
    );
  }
}
