import 'package:flutter/material.dart';
import 'package:onboarding/coaches/view/components/coaches_compnents.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachItem extends StatelessWidget {
  const CoachItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: AppStyles.primaryColor,
              width: 4
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppStyles.boxShadow()
          ),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CoachPhoto("female"),
                    const SizedBox(width: 15),
                    CoachPersonalData(),
                  ],
                ),
                const SizedBox(height: 15,),
                const Divider( color: AppStyles.primaryColorDarker, thickness: 2,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20,2,20,0),
                  child: CoachButtons(mail: "yousefshams232@gmail.com", phone: "201069972292")
                ),
            ],
          ),
        );
  }
}
